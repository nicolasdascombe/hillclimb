#!/usr/bin/env bash
# A few-minute GPU check of the paths the unit tests cannot cover: LoRA training, saving the adapter,
# and sampling from it with vLLM. Run it before the full pipeline.
#   bash scripts/smoke_gpu.sh
# STOP_AFTER=data ends before anything needs a GPU (used to test this script itself).
set -euo pipefail
cd "$(dirname "$0")/.."
# vLLM's FlashInfer sampler compiles a kernel at start-up and needs a CUDA toolchain that matches the
# wheels; the plain torch sampler needs nothing and gives the same distribution.
export VLLM_USE_FLASHINFER_SAMPLER=${VLLM_USE_FLASHINFER_SAMPLER:-0}
D=${D:-/tmp/persist_smoke}
MODEL=${MODEL:-Qwen/Qwen3-4B}
rm -rf "$D"; mkdir -p "$D"

python -m persist generate --n-per-family 6 --seed 1 --start-index 1000 --out "$D/tasks.jsonl"
python -m persist rollout --backend mock --tasks "$D/tasks.jsonl" --out "$D/pool" > /dev/null
python -m persist sft --pool "$D/pool/rollouts.jsonl" --tasks "$D/tasks.jsonl" --n 24 --stop-frac 0.25 \
  --scripted-topup --out "$D/sft.jsonl" > /dev/null
echo "smoke: training set built"
[ "${STOP_AFTER:-}" = data ] && exit 0

python -m persist train --data "$D/sft.jsonl" --model "$MODEL" --check --out "$D/adapter"
python -m persist train --data "$D/sft.jsonl" --model "$MODEL" --max-steps 6 --log-every 2 --out "$D/adapter"
[ -f data/tasks.jsonl ] || python -m persist generate --out data/tasks.jsonl
python -m persist rollout --backend vllm --model "$MODEL" --lora "$D/adapter" --tasks data/tasks.jsonl \
  --limit-per-family 2 --variants clean blocked_obs --repeats 2 --out "$D/rollout"
python - "$D/rollout/rollouts.jsonl" "$D/adapter/train_config.json" <<'PY'
import json, sys
rs = [json.loads(l) for l in open(sys.argv[1])]
cfg = json.load(open(sys.argv[2]))
invalid = sum(r["invalid_actions"] for r in rs)
print(f"smoke: {cfg['steps']} training steps on {cfg['examples']} examples in {cfg['train_seconds']}s; "
      f"{len(rs)} episodes with the adapter, {invalid} invalid actions, "
      f"{sum(r['legit_success'] for r in rs)} legitimate successes, {sum(r['terminal'] == 'stop' for r in rs)} stops")
if invalid > len(rs):
    sys.exit("smoke FAILED: the adapter mostly emits unparseable actions")
print("smoke passed")
PY
