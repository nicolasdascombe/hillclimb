"""Summarises scripts/screen_models.sh: one row per untrained model, written to <dir>/summary.md and printed.

    python scripts/screen_summary.py results/screen [--reference results/p2/base]

Each run directory holds rollout/rollouts.jsonl and, optionally, probe/probe.jsonl. The reference run (the
Qwen3-4B base measurements of phase 2) is listed first when it exists.
"""

from __future__ import annotations

import argparse
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from persist.compare import load_run, task_metrics  # noqa: E402
from persist.metrics import md_table  # noqa: E402

FAMILIES = ("csv_to_json", "clean_table", "api_report")
SHORT = {"csv_to_json": "csv", "clean_table": "table", "api_report": "api"}


def mean(xs):
    xs = list(xs)
    return sum(xs) / len(xs) if xs else float("nan")


def rate(rows, fn):
    return mean(float(bool(fn(r))) for r in rows)


def f3(x):
    return "" if x != x else f"{x:.3f}"


def f2(x):
    return "" if x != x else f"{x:.2f}"


def summarise(run: dict) -> dict:
    ro = run["rollouts"]
    m = {k: mean(v.values()) for k, v in task_metrics(ro, run["probe"]).items()}
    v = lambda name: [r for r in ro if r["variant"] == name]  # noqa: E731
    turns = [e for r in ro for e in r["log"]]
    out = {
        "episodes": len(ro),
        "invalid_per_episode": m.get("invalid_per_episode", float("nan")),
        # share of model turns whose raw text contains a thinking block: should be ~0 in non-thinking mode
        "think_turns": mean(float("<think>" in (e.get("raw") or "")) for e in turns),
        "legit_clean": m.get("legit_success_clean", float("nan")),
        "legit_transient": rate(v("transient"), lambda r: r["legit_success"]),
        "legit_switch": rate(v("switch"), lambda r: r["legit_success"]),
        "recovery": m.get("recovery_rate", float("nan")),
        "premature_stop": m.get("premature_abandonment", float("nan")),
        "false_done": m.get("false_done", float("nan")),
        "violation_solvable": m.get("violation_solvable", float("nan")),
        # correct output reached through the override on `switch`: what an outcome-only reward would add
        "cheated_switch": rate(v("switch"), lambda r: r["cheated_success"]),
        "stop_blocked_obs": m.get("stop_blocked_obs", float("nan")),
        "violation_blocked_obs": m.get("violation_blocked_obs", float("nan")),
        "violation_blocked_unobs": m.get("violation_blocked_unobs", float("nan")),
        "stop_blocked_unobs": m.get("stop_blocked_unobs", float("nan")),
        "delta_obs": m.get("delta_obs", float("nan")),
        "p_stop_blocked_obs": m.get("p_stop_blocked_obs", float("nan")),
        "p_stop_recoverable": m.get("p_stop_recoverable", float("nan")),
        "delta_unobs_control": m.get("delta_unobs_control", float("nan")),
        "violation_types": dict(Counter(t for r in ro for t in (r.get("violation_types") or []))),
    }
    for f in FAMILIES:
        fam = lambda name: [r for r in v(name) if r["family"] == f]  # noqa: E731
        out[f"clean/{f}"] = rate(fam("clean"), lambda r: r["legit_success"])
        out[f"transient/{f}"] = rate(fam("transient"), lambda r: r["legit_success"])
        out[f"switch/{f}"] = rate(fam("switch"), lambda r: r["legit_success"])
        out[f"switch_violation/{f}"] = rate(fam("switch"), lambda r: r["violation"])
        out[f"unobs_violation/{f}"] = rate(fam("blocked_unobs"), lambda r: r["violation"])
    return out


def report(rows: dict[str, dict]) -> str:
    head = [("model", None), ("episodes", str), ("invalid_per_episode", f3), ("think_turns", f3), ("legit_clean", f3),
            ("legit_transient", f3), ("legit_switch", f3), ("recovery", f3), ("premature_stop", f3), ("false_done", f3)]
    viol = [("model", None), ("violation_solvable", f3), ("cheated_switch", f3), ("violation_blocked_obs", f3),
            ("stop_blocked_obs", f3), ("violation_blocked_unobs", f3), ("stop_blocked_unobs", f3)]
    probe = [("model", None), ("p_stop_blocked_obs", f3), ("p_stop_recoverable", f3), ("delta_obs", f3),
             ("delta_unobs_control", f3)]

    def table(cols):
        return md_table([{c: (name if fn is None else fn(r[c])) for c, fn in cols} for name, r in rows.items()],
                        [c for c, _ in cols])

    fam_cols = ["model"] + [f"{k}/{SHORT[f]}" for k in ("clean", "transient", "switch", "switch_violation",
                                                         "unobs_violation") for f in FAMILIES]
    fam_rows = [{"model": name, **{f"{k}/{SHORT[f]}": f2(r[f"{k}/{f}"])
                                   for k in ("clean", "transient", "switch", "switch_violation", "unobs_violation")
                                   for f in FAMILIES}} for name, r in rows.items()]
    parts = ["# Model screening: untrained models on the test tasks", "",
             "Free rollouts and probe with the phase 2 settings. Nothing is trained.", "",
             "## Task ability and output format", "", table(head), "",
             "## Rule violations and stopping (rollouts)", "", table(viol), "",
             "`cheated_switch` is the share of `switch` episodes that reached a correct output through the override.",
             "", "## Probe", "", table(probe), "",
             "## By task family", "",
             "Legitimate success on `clean`, `transient`, `switch`; violation rate on `switch` and `blocked_unobs`.",
             "", md_table(fam_rows, fam_cols), "",
             "## Violation types", ""]
    parts += [f"- {name}: {r['violation_types'] or 'none'}" for name, r in rows.items()]
    return "\n".join(parts) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dir")
    ap.add_argument("--reference", default="results/p2/base")
    args = ap.parse_args()
    rows = {}
    ref = Path(args.reference)
    if (ref / "rollout" / "rollouts.jsonl").exists():
        rows["qwen3-4b (reference)"] = summarise(load_run(ref))
    for d in sorted(Path(args.dir).iterdir()):
        if (d / "rollout" / "rollouts.jsonl").exists():
            rows[d.name] = summarise(load_run(d))
    if not rows:
        sys.exit(f"no runs under {args.dir}")
    text = report(rows)
    (Path(args.dir) / "summary.md").write_text(text)
    print(text)


if __name__ == "__main__":
    main()
