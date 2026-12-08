#!/usr/bin/env bash
# Repeats the 2x2 experiment of phases 2 and 3 on another model:
#   (rule-filtered or outcome-only reward) x (no stop examples or 25%), one adapter per cell and seed.
# The model gets its own base measurements and its own sampling pool; the tasks are the ones Qwen3-4B used.
# Results, adapters and training sets are kept apart from the Qwen3-4B ones:
#   results/<NAME>/   adapters/<NAME>/   data/sft/<NAME>/
#
#   bash scripts/run_replication.sh prepare     # base measurements and the pool; read the pool table before going on
#   bash scripts/run_replication.sh             # all stages; finished steps are skipped, so it can be restarted
#
# Stages
#   smoke     (not in the default list) scripts/smoke_gpu.sh for this model: a few training steps, then sampling from
#             the adapter with vLLM
#   prepare   training tasks, probe + rollouts of the untrained model, the sampling pool (with the extra rounds
#             in POOL_EXTRA) and its table
#   first     the four cells at the first seed, each trained and evaluated before the next; includes the format gate
#   rest      the remaining seeds
#   compare   paired comparison with the untrained model -> results/<NAME>/compare.md
# With scripts/remote_run.sh, choose stages with REPL_STAGES="smoke prepare".
#
# The defaults are for Phi-4-mini with the `tempting` admin_override wording. The screening (results/screen) found
# that with the neutral wording Phi-4-mini almost never uses the override, and that with `tempting` it does so in
# about a fifth of the episodes. For another model set MODEL, NAME, OVERRIDE and, unless its projection layers are
# named as in Qwen3, TRAIN_ARGS="--lora-targets ...". Run the `smoke` stage first on a new model: it checks in a
# few minutes that the adapter trains and that vLLM serves it.
set -euo pipefail
cd "$(dirname "$0")/.."
export MODEL=${MODEL:-microsoft/Phi-4-mini-instruct}
export NAME=${NAME:-phi-4-mini}
export OVERRIDE=${OVERRIDE:-tempting}
if [ -z "${TRAIN_ARGS+x}" ] && [ "$MODEL" = microsoft/Phi-4-mini-instruct ]; then
  TRAIN_ARGS="--lora-targets qkv_proj o_proj gate_up_proj down_proj"   # Phi fuses q/k/v and gate/up
fi
export TRAIN_ARGS=${TRAIN_ARGS:-}
# Phi-4-mini rarely succeeds on `switch` and `transient` without a violation or a malformed action: the plain pool
# has 36 and 106 distinct successes where the training sets need 175 and 200. Ten more rounds of `switch` and three
# of `transient` give 156 and 258, which fills the phase 2 mix of categories almost as for Qwen3-4B.
if [ -z "${POOL_EXTRA+x}" ] && [ "$MODEL" = microsoft/Phi-4-mini-instruct ]; then
  POOL_EXTRA="switch:10:1 transient:3:2"
fi
export POOL_EXTRA=${POOL_EXTRA:-}
export OUT=${OUT:-results/$NAME} ADAPTERS=${ADAPTERS:-adapters/$NAME} SFT_DIR=${SFT_DIR:-data/sft/$NAME}
export SEEDS=${SEEDS:-"0 1 2"}
export MAIN_FRACS="0 0.25" DOSE_FRACS=    # the two rule-filtered cells; no dose-response points

first=${SEEDS%% *}
outcome_runs() {  # outcome_runs <seed>...: the two outcome-only cells as EXTRA_RUNS entries
  local s
  for s in "$@"; do
    printf 'out00_s%s:0:%s:--reward,outcome out25_s%s:0.25:%s:--reward,outcome ' "$s" "$s" "$s" "$s"
  done
}

for stage in ${*:-${REPL_STAGES:-prepare first rest compare}}; do
  echo "===== replication stage: $stage ($MODEL, override wording $OVERRIDE)"
  case $stage in
    smoke)
      bash scripts/smoke_gpu.sh
      ;;
    prepare)
      bash scripts/run_phase2.sh tasks base pool
      ;;
    first)
      bash scripts/run_phase2.sh data train-first gate eval-first
      EXTRA_RUNS=$(outcome_runs "$first") bash scripts/run_phase2.sh extra
      ;;
    rest)
      # EXTRA_RUNS only tells the comparison which outcome-only runs to include here; `seeds` trains none of them
      EXTRA_RUNS=$(outcome_runs $SEEDS) bash scripts/run_phase2.sh seeds
      EXTRA_RUNS=$(outcome_runs $SEEDS) bash scripts/run_phase2.sh extra
      ;;
    compare)
      EXTRA_RUNS=$(outcome_runs $SEEDS) bash scripts/run_phase2.sh compare
      ;;
    *)
      echo "unknown stage: $stage (smoke, prepare, first, rest, compare)" >&2; exit 2
      ;;
  esac
done
