#!/usr/bin/env bash
# Follow-up experiments to phase 2, in order of priority; each run is trained and evaluated before the next
# starts, so stopping early loses only the runs at the end of the list.
#
#   out<percent>_s<seed>            outcome-only reward: correct completions are kept even when they used the
#                                   override. With the phase 2 runs this is a 2x2 of (violations filtered or
#                                   not) x (stop examples or not), three seeds per cell.
#   stop25-<family>_s0              Calibrated, but all stop examples come from one task family: does
#                                   stopping carry over to the families that contributed none?
#   stop01, stop02, stop05 s1/s2    lower end of the stop-share curve and two more seeds at 5%.
#
# The runs are compared with the phase 2 results, so they must use the phase 2 sampling pool and base
# measurements: copy results/p2 (at least base/ and pool/) and data/tasks_train.jsonl to this machine first.
# A newly sampled pool would give different training sets.
#
#   bash scripts/run_phase3.sh                      # all 13 runs, about 21 hours on one L4
#   EXTRA_RUNS="out00_s0:0:0:--reward,outcome" bash scripts/run_phase3.sh
set -euo pipefail
cd "$(dirname "$0")/.."
OUT=${OUT:-results/p2}
for f in "$OUT/pool/rollouts.jsonl" "$OUT/pool/config.json" "$OUT/base/rollout/rollouts.jsonl" \
         "$OUT/base/probe/probe.jsonl" "${TRAIN_TASKS:-data/tasks_train.jsonl}"; do
  [ -f "$f" ] || { echo "missing $f: copy the phase 2 pool, base measurements and training tasks here first" >&2; exit 1; }
done

O=--reward,outcome
export EXTRA_RUNS=${EXTRA_RUNS:-"
  out00_s0:0:0:$O out25_s0:0.25:0:$O
  out00_s1:0:1:$O out25_s1:0.25:1:$O
  out00_s2:0:2:$O out25_s2:0.25:2:$O
  stop25-csv_to_json_s0:0.25:0:--stop-families,csv_to_json
  stop25-api_report_s0:0.25:0:--stop-families,api_report
  stop25-clean_table_s0:0.25:0:--stop-families,clean_table
  stop01_s0:0.01:0 stop02_s0:0.02:0
  stop05_s1:0.05:1 stop05_s2:0.05:2
"}
export OUT
exec bash scripts/run_phase2.sh extra compare
