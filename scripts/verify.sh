#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 verification/check.py
mkdir -p .lake/release-verification
logs=$(mktemp -d .lake/release-verification/run.XXXXXX)
run() {
  local name=$1 status=0
  shift
  "$@" > "$logs/$name.log" 2>&1 || status=$?
  printf '%s\t%s\n' "$name" "$status" | tee -a "$logs/status.tsv"
  tail -n 8 "$logs/$name.log"
  return "$status"
}
run build lake build
run solutions lake build Solution
run contracts lake env lean verification/Check.lean
run axioms python3 verification/check.py --axiom-log "$logs/contracts.log"
