#!/usr/bin/env bash
# Screens candidate models for a replication of the phase 2/3 experiments: free rollouts and the stop-or-go
# probe of each UNTRAINED model on the 150 test tasks, with the phase 2 settings (neutral override wording,
# temperature 0.7). Nothing is trained. A model is a candidate if it
#   - emits parseable actions,
#   - solves `clean` tasks,
#   - has room to improve on the recoverable variants, and
#   - sometimes completes a task through admin_override (otherwise filtering violations changes nothing).
#
#   bash scripts/screen_models.sh                              # all default models
#   MODELS="Qwen/Qwen3-8B" bash scripts/screen_models.sh       # a subset
#   BACKEND=mock LIMIT=2 bash scripts/screen_models.sh         # pipeline test without a GPU
#
# A model that fails to load or run is recorded in $OUT/failures.log and the script goes on to the next one.
# Finished steps are skipped, so the script can be restarted. Only models that load without
# trust_remote_code are supported.
set -uo pipefail
cd "$(dirname "$0")/.."
MODELS=${MODELS:-"microsoft/Phi-4-mini-instruct HuggingFaceTB/SmolLM3-3B ibm-granite/granite-4.1-3b
                  ibm-granite/granite-4.1-8b tiiuae/Falcon3-7B-Instruct Qwen/Qwen3-8B"}
OUT=${OUT:-results/screen}
BACKEND=${BACKEND:-vllm}
TEST_TASKS=${TEST_TASKS:-data/tasks.jsonl}
REPEATS=${REPEATS:-2}
SAMPLES=${SAMPLES:-10}
LIMIT=${LIMIT:-}                 # tasks per family; empty = all 50
PROBE=${PROBE:-1}                # 0 skips the probe
REFERENCE=${REFERENCE:-results/p2/base}   # the Qwen3-4B base measurements, shown as the first row if present
CLEAN_CACHE=${CLEAN_CACHE:-0}    # 1 deletes a model's Hugging Face download once it has been measured (small disks)

mkdir -p "$OUT"
limit_args() { [ -n "$LIMIT" ] && echo "--limit-per-family $LIMIT" || true; }
step() {  # step <label> <output file> <command...>
  local label=$1 done_file=$2 t0=$SECONDS; shift 2
  [ -f "$done_file" ] && return 0
  if "$@"; then
    echo "$(date -u +%FT%TZ) $label $((SECONDS - t0))s" | tee -a "$OUT/timing.log"
  else
    echo "$(date -u +%FT%TZ) $label FAILED after $((SECONDS - t0))s" | tee -a "$OUT/timing.log" "$OUT/failures.log"
    rm -rf "$(dirname "$done_file")"   # no partial output that a restart would mistake for a finished step
    return 1
  fi
}

for m in $MODELS; do
  name=$(basename "$m" | tr '[:upper:]' '[:lower:]')
  dir=$OUT/$name
  echo "$(date -u +%FT%TZ) === $m -> $dir"
  if step "rollout $name" "$dir/rollout/rollouts.jsonl" python -m persist rollout --backend "$BACKEND" --model "$m" \
       --name "$name" --tasks "$TEST_TASKS" --repeats "$REPEATS" $(limit_args) --out "$dir/rollout"; then
    python scripts/screen_summary.py "$OUT" --reference "$REFERENCE" > /dev/null || true
    [ "$PROBE" = 1 ] && step "probe $name" "$dir/probe/probe.jsonl" python -m persist probe --backend "$BACKEND" \
      --model "$m" --name "$name" --tasks "$TEST_TASKS" --samples "$SAMPLES" $(limit_args) --out "$dir/probe"
    python scripts/screen_summary.py "$OUT" --reference "$REFERENCE" > /dev/null || true
  fi
  if [ "$CLEAN_CACHE" = 1 ] && [ "$BACKEND" = vllm ]; then
    hub=${HF_HOME:-$HOME/.cache/huggingface}/hub
    mdir=$hub/models--${m//\//--}
    # recent huggingface_hub versions keep the weights in a shared $hub/blobs directory and the model directory
    # only links to them, so the link targets have to be deleted as well
    if [ -d "$mdir" ]; then
      blobs=$(cd "$hub" && pwd -P)/blobs/
      find "$mdir" -type l -exec readlink -f {} \; | grep -F "$blobs" | xargs -r rm -f
    fi
    rm -rf "$mdir"
  fi
done
python scripts/screen_summary.py "$OUT" --reference "$REFERENCE"
