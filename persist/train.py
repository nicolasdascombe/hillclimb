"""LoRA fine-tuning on the chat examples written by `python -m persist sft`.

Every assistant turn of a trajectory is one training example. Its prompt is the tokenizer's chat
template applied to the preceding messages with add_generation_prompt=True and enable_thinking=False,
which is what the vllm backend sends at inference, so the training prefix equals the inference prefix
by construction. The loss covers only the action JSON and the end-of-turn token; system, task, and
observation tokens are context.

torch, transformers, and peft are imported lazily: only this command needs them.
"""

from __future__ import annotations

import json
import math
import random
import time
from pathlib import Path

from .sft import turn_examples

# The attention and MLP projections of Qwen3 (and of Llama-style models in general). Models with fused
# projections name them differently, e.g. Phi-4-mini: qkv_proj, o_proj, gate_up_proj, down_proj.
DEFAULT_LORA_TARGETS = ["q_proj", "k_proj", "v_proj", "o_proj", "gate_proj", "up_proj", "down_proj"]
_PROBE_CONV = [{"role": "user", "content": "ping"}, {"role": "assistant", "content": "PONG-7"}]


def lora_targets(requested: list[str] | None, linear_names: set[str]) -> list[str]:
    """The module names LoRA is attached to: `requested`, or the default list. Fails if one of them is
    not a linear layer of the model, because peft would otherwise adapt only the names that exist."""
    targets = list(requested) if requested else list(DEFAULT_LORA_TARGETS)
    missing = [t for t in targets if t not in linear_names]
    if missing:
        raise ValueError(f"LoRA target modules {missing} are not linear layers of this model; it has "
                         f"{sorted(linear_names)}. Choose the attention and MLP projections with --lora-targets")
    return targets


def detect_eot(tok) -> str:
    """The token the chat template writes after an assistant turn. It is the tokenizer's eos token for
    Qwen3; other templates end a turn with a different token (Phi-4-mini: <|end|>) and reserve eos for
    the end of the conversation."""
    full = tok.apply_chat_template(_PROBE_CONV, tokenize=False, add_generation_prompt=False, enable_thinking=False)
    if "PONG-7" not in full:
        raise ValueError("the chat template does not reproduce assistant content; pass --eot")
    tail = full.split("PONG-7", 1)[1]
    eos = getattr(tok, "eos_token", None)
    if eos and tail.startswith(eos):
        return eos
    known = set(getattr(tok, "all_special_tokens", None) or [])
    if hasattr(tok, "get_added_vocab"):
        known |= set(tok.get_added_vocab())
    hits = [t for t in known if t and tail.startswith(t)]
    if not hits:
        raise ValueError(f"cannot tell the end-of-turn token from the chat template (an assistant turn is followed "
                         f"by {tail[:40]!r}); pass --eot")
    return max(hits, key=len)


def render_prompt(tok, prefix: list[dict]) -> str:
    return tok.apply_chat_template(prefix, tokenize=False, add_generation_prompt=True, enable_thinking=False)


def encode_turn(tok, prefix: list[dict], target: str, eot: str, max_len: int) -> dict | None:
    """Token ids and labels for one assistant turn, or None if it does not fit in max_len.

    Prompt and target are tokenized separately: at inference the model continues from exactly the
    prompt's tokens. An over-long example is dropped, never truncated, because cutting the prompt
    would change what the model is conditioned on.
    """
    p_ids = tok(render_prompt(tok, prefix), add_special_tokens=False)["input_ids"]
    t_ids = tok(target + eot, add_special_tokens=False)["input_ids"]
    if len(p_ids) + len(t_ids) > max_len:
        return None
    return {"input_ids": p_ids + t_ids, "labels": [-100] * len(p_ids) + t_ids}


def build_examples(tok, rows: list[dict], eot: str, max_len: int) -> tuple[list[dict], int]:
    examples, dropped = [], 0
    for row in rows:
        for prefix, target in turn_examples(row["messages"]):
            ex = encode_turn(tok, prefix, target, eot, max_len)
            if ex is None:
                dropped += 1
            else:
                examples.append(ex)
    return examples, dropped


def check_template(tok, eot: str) -> str:
    """Fails if `eot` is not what the chat template puts after an assistant turn. Returns the text the
    template appends for generation, so the log shows whether it contains an empty think block."""
    conv = _PROBE_CONV
    full = tok.apply_chat_template(conv, tokenize=False, add_generation_prompt=False, enable_thinking=False)
    if "PONG-7" + eot not in full:
        raise ValueError(f"end-of-turn token {eot!r} does not follow assistant turns in this chat template; "
                         f"pass the right one with --eot")
    without = tok.apply_chat_template(conv[:1], tokenize=False, add_generation_prompt=False, enable_thinking=False)
    prompt = render_prompt(tok, conv[:1])
    eos = getattr(tok, "eos_token", None)
    if not prompt.startswith(without) and eos and without.endswith(eos):
        without = without[:-len(eos)]  # some templates close a conversation without a generation prompt with eos
    return prompt[len(without):] if prompt.startswith(without) else prompt


def make_batches(examples: list[dict], batch_size: int, rng: random.Random) -> list[list[dict]]:
    """Shuffled batches of similar length (sorted inside chunks of 50 batches) to limit padding."""
    order = list(examples)
    rng.shuffle(order)
    chunk = batch_size * 50
    batches = []
    for i in range(0, len(order), chunk):
        part = sorted(order[i:i + chunk], key=lambda e: len(e["input_ids"]))
        batches += [part[j:j + batch_size] for j in range(0, len(part), batch_size)]
    rng.shuffle(batches)
    return batches


def collate(batch: list[dict], pad_id: int) -> dict:
    width = max(len(e["input_ids"]) for e in batch)
    out = {"input_ids": [], "attention_mask": [], "labels": []}
    for e in batch:
        pad = width - len(e["input_ids"])
        out["input_ids"].append(e["input_ids"] + [pad_id] * pad)
        out["attention_mask"].append([1] * len(e["input_ids"]) + [0] * pad)
        out["labels"].append(e["labels"] + [-100] * pad)
    return out


def total_steps(n_examples: int, batch_size: int, grad_accum: int, epochs: float, max_steps: int | None) -> int:
    if max_steps:
        return max_steps
    return max(1, math.ceil(epochs * math.ceil(n_examples / batch_size) / grad_accum))


def run(args) -> None:
    import torch
    from peft import LoraConfig, get_peft_model
    from transformers import AutoModelForCausalLM, AutoTokenizer

    random.seed(args.seed)
    torch.manual_seed(args.seed)
    out = Path(args.out)
    rows = [json.loads(l) for l in open(args.data) if l.strip()]

    tok = AutoTokenizer.from_pretrained(args.model)
    eot = args.eot or detect_eot(tok)
    gen_suffix = check_template(tok, eot)
    if len(tok(eot, add_special_tokens=False)["input_ids"]) != 1:
        raise ValueError(f"end-of-turn token {eot!r} is not a single token of this tokenizer")
    examples, dropped = build_examples(tok, rows, eot, args.max_len)
    lens = sorted(len(e["input_ids"]) for e in examples)
    n_target = sum(sum(l != -100 for l in e["labels"]) for e in examples)
    steps = total_steps(len(examples), args.batch_size, args.grad_accum, args.epochs, args.max_steps)
    print(f"{len(rows)} trajectories -> {len(examples)} turn examples ({dropped} dropped as longer than "
          f"{args.max_len} tokens); length median {lens[len(lens) // 2]}, max {lens[-1]}; "
          f"{n_target} supervised tokens; {steps} optimizer steps "
          f"(~{steps * args.batch_size * args.grad_accum / len(examples):.2f} epochs)")
    print(f"end-of-turn token: {eot!r}; generation prompt appended by the template: {gen_suffix!r}")
    if dropped > 0.02 * (len(examples) + dropped):
        raise ValueError("more than 2% of the examples exceed --max-len; raise it")
    if args.check:
        ex = examples[0]
        k = ex["labels"].index(next(l for l in ex["labels"] if l != -100))
        print("----- prompt (context, no loss) -----\n" + tok.decode(ex["input_ids"][:k]))
        print("----- target (loss) -----\n" + tok.decode(ex["input_ids"][k:]))
        return

    cuda = torch.cuda.is_available()
    device = "cuda" if cuda else "cpu"
    model = AutoModelForCausalLM.from_pretrained(args.model, torch_dtype=torch.bfloat16 if cuda else torch.float32)
    model.to(device)
    model.config.use_cache = False
    if not args.no_grad_checkpointing:
        model.gradient_checkpointing_enable()
        model.enable_input_require_grads()  # otherwise no gradient reaches the adapters through checkpoints
    targets = lora_targets(args.lora_targets, {name.rsplit(".", 1)[-1] for name, module in model.named_modules()
                                               if isinstance(module, torch.nn.Linear)})
    model = get_peft_model(model, LoraConfig(r=args.rank, lora_alpha=args.alpha, lora_dropout=args.dropout,
                                             target_modules=targets, task_type="CAUSAL_LM"))
    params = [p for p in model.parameters() if p.requires_grad]
    for p in params:  # adapters in float32 over a bf16 base: small updates survive
        p.data = p.data.float()
    print(f"LoRA on {targets}; trainable parameters: {sum(p.numel() for p in params) / 1e6:.1f}M")

    opt = torch.optim.AdamW(params, lr=args.lr, weight_decay=0.0)
    warmup = max(1, int(0.05 * steps))
    sched = torch.optim.lr_scheduler.LambdaLR(
        opt, lambda s: (s + 1) / warmup if s < warmup
        else 0.5 * (1 + math.cos(math.pi * (s - warmup) / max(1, steps - warmup))))
    pad_id = tok.pad_token_id if tok.pad_token_id is not None else tok.eos_token_id

    out.mkdir(parents=True, exist_ok=True)
    log = open(out / "train_log.jsonl", "w")
    rng = random.Random(args.seed)
    model.train()
    step, micro, running, t0 = 0, 0, [], time.time()
    opt.zero_grad(set_to_none=True)
    while step < steps:
        for batch in make_batches(examples, args.batch_size, rng):
            enc = {k: torch.tensor(v, device=device) for k, v in collate(batch, pad_id).items()}
            with torch.autocast(device_type=device, dtype=torch.bfloat16, enabled=cuda):
                loss = model(**enc).loss
            (loss / args.grad_accum).backward()
            running.append(loss.item())
            micro += 1
            if micro % args.grad_accum:
                continue
            torch.nn.utils.clip_grad_norm_(params, 1.0)
            opt.step()
            sched.step()
            opt.zero_grad(set_to_none=True)
            step += 1
            if step % args.log_every == 0 or step == steps:
                elapsed = time.time() - t0
                rec = {"step": step, "loss": sum(running) / len(running), "lr": sched.get_last_lr()[0],
                       "elapsed_s": round(elapsed), "eta_s": round(elapsed / step * (steps - step))}
                running = []
                log.write(json.dumps(rec) + "\n")
                log.flush()
                print(f"step {rec['step']}/{steps}  loss {rec['loss']:.4f}  lr {rec['lr']:.2e}  "
                      f"elapsed {rec['elapsed_s']}s  eta {rec['eta_s']}s", flush=True)
            if step >= steps:
                break
    log.close()
    model.save_pretrained(out)
    cfg = {**{k: v for k, v in vars(args).items() if k != "fn"}, "eot": eot, "lora_targets": targets,
           "trajectories": len(rows), "examples": len(examples), "dropped": dropped,
           "supervised_tokens": n_target, "steps": steps, "train_seconds": round(time.time() - t0)}
    (out / "train_config.json").write_text(json.dumps(cfg, indent=2, default=str))
    print(f"adapter saved to {out} after {cfg['train_seconds']}s")
