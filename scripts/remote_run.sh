#!/usr/bin/env bash
# Runs phase 2 on a fresh GPU machine (Ubuntu with an NVIDIA driver, e.g. an AWS Deep Learning Base AMI).
#   bash scripts/remote_run.sh         # starts in the background; safe to disconnect
#   tail -f results/p2/run.log         # follow progress
# The machine powers itself off two minutes after the pipeline ends, whether it succeeded or failed,
# and after MAX_HOURS at the latest, so a forgotten instance cannot keep billing for compute.
# POWEROFF=0 disables both. Environment variables for run_phase2.sh (SEEDS, STEPS, ...) pass through.
# PIPELINE selects the script to run, e.g. PIPELINE=scripts/run_phase3.sh for the follow-up runs.
set -euo pipefail
cd "$(dirname "$0")/.."
MAX_HOURS=${MAX_HOURS:-24}
POWEROFF=${POWEROFF:-1}

if [ "${1:-}" != "--inner" ]; then
  mkdir -p results/p2
  setsid nohup bash "$0" --inner >> results/p2/run.log 2>&1 < /dev/null &
  echo "started (pid $!); log: results/p2/run.log"
  exit 0
fi

finish() {
  local code=$?
  echo "$(date -u +%FT%TZ) pipeline exited with status $code"
  echo "$code" > results/p2/exit_status
  if [ "$POWEROFF" = 1 ]; then sudo shutdown -c || true; sudo shutdown -h +2; fi
}
trap finish EXIT
rm -f results/p2/exit_status  # from an earlier run on this machine or copied along with its results
[ "$POWEROFF" = 1 ] && sudo shutdown -h "+$((MAX_HOURS * 60))"

echo "$(date -u +%FT%TZ) setup"
nvidia-smi
# venv support, and Python headers for the kernels torch and triton compile on first use
python3 -c "import ensurepip, sysconfig, os, sys; sys.exit(not os.path.exists(os.path.join(sysconfig.get_paths()['include'], 'Python.h')))" \
  || { sudo apt-get update -q; sudo apt-get install -y -q python3-venv python3-dev; }
[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
pip install -q --upgrade pip
pip install -q "vllm>=0.8" peft pytest
python -m pytest -q
bash "${PIPELINE:-scripts/run_phase2.sh}"
