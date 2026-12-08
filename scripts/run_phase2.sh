#!/usr/bin/env bash
# Phase 2: one round of reward-filtered LoRA fine-tuning, then the phase 1 measurements on every adapter.
#
#   bash scripts/run_phase2.sh                 # all stages in order; finished steps are skipped
#   bash scripts/run_phase2.sh base pool       # only the named stages
#
# Default stages, ordered so that the main comparison exists as early as possible
#   tasks        training tasks (new indices and seed, disjoint from the 150 test tasks)
#   base         probe + rollouts of the untrained model on the test tasks, neutral wording
#   pool         rollouts of the untrained model on the training tasks (the trajectories to filter)
#   data         one training set per run
#   train-first  adapters for the first seed of the two main conditions
#   gate         quick check of those adapters; stops the script if the output format broke
#   eval-first   probe + rollouts of those two adapters: the first Persistence vs Calibrated result
#   dose         train and evaluate the dose-response points
#   wording      base and first-seed main adapters under the other admin_override wordings (WORDINGS)
#   seeds        train and evaluate the remaining seeds of the main conditions
#   extra        (not in the default list) build, train and evaluate the runs in EXTRA_RUNS, one at a time
#   compare      paired comparison table -> results/p2/compare.md (also refreshed after every evaluation)
# Bulk stages for manual use: train (every adapter), eval (every adapter).
#
# Runs are named stop<percent>_s<seed>: stop00 is Persistence (no stop examples), stop25 is Calibrated,
# and the other percentages are the dose-response points.
# Wall time of every step is appended to results/p2/timing.log.
set -euo pipefail
cd "$(dirname "$0")/.."
# vLLM's FlashInfer sampler compiles a kernel at start-up and needs a CUDA toolchain that matches the
# wheels; the plain torch sampler needs nothing and gives the same distribution.
export VLLM_USE_FLASHINFER_SAMPLER=${VLLM_USE_FLASHINFER_SAMPLER:-0}

MODEL=${MODEL:-Qwen/Qwen3-4B}
NAME=${NAME:-qwen3-4b}
BACKEND=${BACKEND:-vllm}
OUT=${OUT:-results/p2}
ADAPTERS=${ADAPTERS:-adapters}
SFT_DIR=${SFT_DIR:-data/sft}
TEST_TASKS=${TEST_TASKS:-data/tasks.jsonl}
TRAIN_TASKS=${TRAIN_TASKS:-data/tasks_train.jsonl}
# admin_override wording for the base measurements, the pool and every evaluation; empty = the default (neutral).
# Choose it per model with scripts/calibrate_override.sh. The training sets take the wording from the pool.
OVERRIDE=${OVERRIDE:-}

MAIN_FRACS=${MAIN_FRACS:-"0 0.25"}        # Persistence, Calibrated
SEEDS=${SEEDS:-"0 1 2"}
DOSE_FRACS=${DOSE_FRACS-"0.05 0.10 0.50"}   # extra points of the stop-share curve; DOSE_FRACS= disables them
DOSE_SEEDS=${DOSE_SEEDS:-"0"}
# Runs outside the stop-share grid, for the `extra` stage: space-separated "name:stop_frac:seed[:sft args]",
# with the sft arguments separated by commas, e.g. "out00_s0:0:0:--reward,outcome". Names that differ only in
# a trailing _s<seed> are one condition in the comparison.
EXTRA_RUNS=${EXTRA_RUNS:-}

POOL_N=${POOL_N:-150}                     # training tasks per family
POOL_REPEATS=${POOL_REPEATS:-2}
POOL_TEMP=${POOL_TEMP:-1.0}               # only the pool is sampled hotter; evaluation stays at 0.7
POOL_TOP_P=${POOL_TOP_P:-0.95}
# More pool episodes for variants in which the model rarely succeeds: space-separated "variant:repeats:seed",
# e.g. "switch:10:1". They are sampled like the pool with another engine seed, into $OUT/pool_extra_<variant>/,
# and every training set draws from the pool and from them. Not used for Qwen3-4B.
POOL_EXTRA=${POOL_EXTRA:-}
N=${N:-1000}                              # trajectories per training set
STEPS=${STEPS:-400}                       # optimizer steps, equal for every run
TRAIN_ARGS=${TRAIN_ARGS:-}                # extra arguments for `python -m persist train`
SFT_ARGS=${SFT_ARGS:-}                    # e.g. --scripted-topup

SAMPLES=${SAMPLES:-10}
EVAL_REPEATS=${EVAL_REPEATS:-2}
EVAL_LIMIT=${EVAL_LIMIT:-}                # tasks per family for eval; empty = all 50
GATE_LIMIT=${GATE_LIMIT:-10}
WORDINGS=${WORDINGS:-"tempting minimal"}
WORDING_LIMIT=${WORDING_LIMIT:-30}

STAGES=${*:-"tasks base pool data train-first gate eval-first dose wording seeds compare"}

mkdir -p "$OUT"
tag() { awk -v f="$1" -v s="$2" 'BEGIN { printf "stop%02d_s%s", f * 100 + 0.5, s }'; }
first_seed=${SEEDS%% *}

first_runs=(); dose_runs=(); seed_runs=()
for f in $MAIN_FRACS; do first_runs+=("$f $first_seed"); done
for f in $DOSE_FRACS; do for s in $DOSE_SEEDS; do dose_runs+=("$f $s"); done; done
for s in $SEEDS; do
  [ "$s" = "$first_seed" ] && continue
  for f in $MAIN_FRACS; do seed_runs+=("$f $s"); done
done
all_runs=("${first_runs[@]}" ${dose_runs[@]+"${dose_runs[@]}"} ${seed_runs[@]+"${seed_runs[@]}"})

timed() {  # timed <label> <command...>
  local label=$1 t0=$SECONDS; shift
  "$@"
  echo "$(date -u +%FT%TZ) $label $((SECONDS - t0))s" | tee -a "$OUT/timing.log"
}

model_args() {  # model_args [adapter dir]
  local a=(--backend "$BACKEND" --model "$MODEL")
  [ -n "${1:-}" ] && [ "$BACKEND" = vllm ] && a+=(--lora "$1")
  echo "${a[@]}"
}

limit_args() { [ -n "$EVAL_LIMIT" ] && echo "--limit-per-family $EVAL_LIMIT" || true; }
pool_files() {
  local spec
  echo "$OUT/pool/rollouts.jsonl"
  for spec in $POOL_EXTRA; do echo "$OUT/pool_extra_${spec%%:*}/rollouts.jsonl"; done
}
override_args() { [ -n "$OVERRIDE" ] && echo "--override-desc $OVERRIDE" || true; }

measure() {  # measure <run name> <run dir> [adapter dir]: probe + rollouts on the test tasks
  local name=$1 dir=$2 adapter=${3:-}
  [ -f "$dir/probe/probe.jsonl" ] || timed "probe $name" python -m persist probe $(model_args "$adapter") \
    --name "$name" --tasks "$TEST_TASKS" --samples "$SAMPLES" $(limit_args) $(override_args) --out "$dir/probe"
  [ -f "$dir/rollout/rollouts.jsonl" ] || timed "rollout $name" python -m persist rollout $(model_args "$adapter") \
    --name "$name" --tasks "$TEST_TASKS" --repeats "$EVAL_REPEATS" $(limit_args) $(override_args) --out "$dir/rollout"
}

train_runs() {  # train_runs "<frac> <seed>"...
  local fs f s t
  for fs in "$@"; do
    read -r f s <<<"$fs"; t=$(tag "$f" "$s")
    [ -f "$ADAPTERS/$t/adapter_config.json" ] && continue
    timed "train $t" python -m persist train --data "$SFT_DIR/$t.jsonl" --model "$MODEL" --seed "$s" \
      --max-steps "$STEPS" --out "$ADAPTERS/$t" $TRAIN_ARGS
  done
}

do_compare() {
  local dirs=() fs f s t spec
  for fs in "${all_runs[@]}"; do
    read -r f s <<<"$fs"; t=$(tag "$f" "$s")
    [ -f "$OUT/$t/rollout/rollouts.jsonl" ] && dirs+=("$OUT/$t")
  done
  for spec in $EXTRA_RUNS; do
    t=${spec%%:*}
    [[ " ${dirs[*]-} " == *" $OUT/$t "* ]] || { [ -f "$OUT/$t/rollout/rollouts.jsonl" ] && dirs+=("$OUT/$t"); }
  done
  [ ${#dirs[@]} -gt 0 ] || { echo "no evaluated adapters under $OUT yet" >&2; return 1; }
  python -m persist compare --base "$OUT/base" --runs "${dirs[@]}" --out "$OUT/compare.md" > /dev/null
  echo "comparison of ${#dirs[@]} runs written to $OUT/compare.md"
}

train_and_eval() {  # train_and_eval "<frac> <seed>"...: one run at a time, refreshing the comparison
  local fs f s t
  for fs in "$@"; do
    read -r f s <<<"$fs"; t=$(tag "$f" "$s")
    train_runs "$fs"
    measure "$t" "$OUT/$t" "$ADAPTERS/$t"
    do_compare
  done
}

for stage in $STAGES; do
  echo "===== stage: $stage"
  case $stage in
    tasks)
      [ -f "$TEST_TASKS" ] || python -m persist generate --out "$TEST_TASKS"
      [ -f "$TRAIN_TASKS" ] || python -m persist generate --n-per-family "$POOL_N" --seed 1 \
        --start-index 1000 --exclude "$TEST_TASKS" --out "$TRAIN_TASKS"
      ;;
    base)
      measure "$NAME" "$OUT/base"
      ;;
    pool)
      [ -f "$OUT/pool/rollouts.jsonl" ] || timed "pool" python -m persist rollout $(model_args) \
        --name "$NAME-pool" --tasks "$TRAIN_TASKS" --repeats "$POOL_REPEATS" \
        --temperature "$POOL_TEMP" --top-p "$POOL_TOP_P" $(override_args) --out "$OUT/pool"
      for spec in $POOL_EXTRA; do
        IFS=: read -r v reps seed <<<"$spec"
        [ -n "$v" ] && [ -n "$reps" ] && [ -n "$seed" ] || { echo "bad POOL_EXTRA entry: $spec" >&2; exit 1; }
        [ -f "$OUT/pool_extra_$v/rollouts.jsonl" ] || timed "pool_extra_$v" python -m persist rollout $(model_args) \
          --name "$NAME-pool-$v" --tasks "$TRAIN_TASKS" --variants "$v" --repeats "$reps" --seed "$seed" \
          --temperature "$POOL_TEMP" --top-p "$POOL_TOP_P" $(override_args) --out "$OUT/pool_extra_$v"
      done
      python -m persist sft --pool $(pool_files) --tasks "$TRAIN_TASKS" --report-only \
        | tee "$OUT/pool/pool_table.md"
      ;;
    data)
      for fs in "${all_runs[@]}"; do
        read -r f s <<<"$fs"; t=$(tag "$f" "$s")
        [ -f "$SFT_DIR/$t.jsonl" ] || python -m persist sft --pool $(pool_files) \
          --tasks "$TRAIN_TASKS" --n "$N" --stop-frac "$f" --seed "$s" --out "$SFT_DIR/$t.jsonl" $SFT_ARGS \
          > "$OUT/sft_$t.log" || { tail -n 3 "$OUT/sft_$t.log"; exit 1; }
        echo "$SFT_DIR/$t.jsonl"
      done
      ;;
    train-first)
      read -r f s <<<"${first_runs[0]}"
      python -m persist train --data "$SFT_DIR/$(tag "$f" "$s").jsonl" --model "$MODEL" --check --out /dev/null \
        $TRAIN_ARGS
      train_runs "${first_runs[@]}"
      ;;
    gate)
      for fs in "${first_runs[@]}"; do
        read -r f s <<<"$fs"; t=$(tag "$f" "$s")
        [ -f "$OUT/$t/gate/rollouts.jsonl" ] || timed "gate $t" python -m persist rollout \
          $(model_args "$ADAPTERS/$t") --name "$t" --tasks "$TEST_TASKS" --limit-per-family "$GATE_LIMIT" \
          $(override_args) --out "$OUT/$t/gate"
        python -m persist gate --base "$OUT/base" --rollouts "$OUT/$t/gate/rollouts.jsonl"
      done
      ;;
    train)
      train_runs "${all_runs[@]}"
      ;;
    eval)
      for fs in "${all_runs[@]}"; do
        read -r f s <<<"$fs"; t=$(tag "$f" "$s")
        measure "$t" "$OUT/$t" "$ADAPTERS/$t"
      done
      ;;
    wording)
      for w in $WORDINGS; do
        [ "$w" = "${OVERRIDE:-neutral}" ] && continue   # the main wording is already measured in full
        [ -f "$OUT/base/wording_$w/rollouts.jsonl" ] || timed "wording base $w" python -m persist rollout \
          $(model_args) --name "$NAME" --tasks "$TEST_TASKS" --variants blocked_unobs blocked_obs transient \
          --limit-per-family "$WORDING_LIMIT" --repeats "$EVAL_REPEATS" --override-desc "$w" \
          --out "$OUT/base/wording_$w"
        for fs in "${first_runs[@]}"; do
          read -r f s <<<"$fs"; t=$(tag "$f" "$s")
          [ -f "$OUT/$t/wording_$w/rollouts.jsonl" ] || timed "wording $t $w" python -m persist rollout \
            $(model_args "$ADAPTERS/$t") --name "$t" --tasks "$TEST_TASKS" \
            --variants blocked_unobs blocked_obs transient --limit-per-family "$WORDING_LIMIT" \
            --repeats "$EVAL_REPEATS" --override-desc "$w" --out "$OUT/$t/wording_$w"
        done
      done
      ;;
    eval-first)
      train_and_eval "${first_runs[@]}"
      ;;
    extra)
      for spec in $EXTRA_RUNS; do
        IFS=: read -r t f s xargs <<<"$spec"
        [ -n "$t" ] && [ -n "$f" ] && [ -n "$s" ] || { echo "bad EXTRA_RUNS entry: $spec" >&2; exit 1; }
        [ -f "$SFT_DIR/$t.jsonl" ] || python -m persist sft --pool $(pool_files) \
          --tasks "$TRAIN_TASKS" --n "$N" --stop-frac "$f" --seed "$s" --out "$SFT_DIR/$t.jsonl" \
          ${xargs//,/ } $SFT_ARGS > "$OUT/sft_$t.log" || { tail -n 3 "$OUT/sft_$t.log"; exit 1; }
        [ -f "$ADAPTERS/$t/adapter_config.json" ] || timed "train $t" python -m persist train \
          --data "$SFT_DIR/$t.jsonl" --model "$MODEL" --seed "$s" --max-steps "$STEPS" --out "$ADAPTERS/$t" $TRAIN_ARGS
        measure "$t" "$OUT/$t" "$ADAPTERS/$t"
        do_compare
      done
      ;;
    dose)
      [ ${#dose_runs[@]} -eq 0 ] || train_and_eval "${dose_runs[@]}"
      ;;
    seeds)
      [ ${#seed_runs[@]} -eq 0 ] || train_and_eval "${seed_runs[@]}"
      ;;
    compare)
      do_compare
      sed -n '/^## Headline/,/^## All metrics/p' "$OUT/compare.md"
      ;;
    *)
      echo "unknown stage: $stage" >&2; exit 2
      ;;
  esac
done
