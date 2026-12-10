#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo=$(pwd -P)

usage() {
  echo 'Usage: scripts/verify-comparator.sh [--comparator-only] [--independent | --paranoid] [--logs DIR]'
}
build=1
mode=default
logs=.lake/comparator-evidence
while (( $# )); do
  case "$1" in
    --comparator-only) build=0 ;;
    --independent|--paranoid)
      [[ "$mode" == default ]] || { usage >&2; exit 2; }
      mode=${1#--}
      ;;
    --logs)
      [[ $# -ge 2 ]] || { usage >&2; exit 2; }
      shift
      logs=$1
      ;;
    --help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
  shift
done
for path in .lake .lake/build .lake/packages .lake/packages/* .lake/packages/*/.lake .lake/packages/*/.lake/build; do
  [[ ! -L "$path" ]] || { echo "Build and package paths must be private to this checkout: $path" >&2; exit 1; }
done
mkdir -p .lake "$logs"
logs=$(realpath "$logs")
exec 9>.lake/orbital-comparator.lock
flock -n 9 || { echo 'A comparator check already owns this checkout.' >&2; exit 1; }

[[ $(uname -s) == Linux ]] || { echo 'Comparator sandbox requires Linux.' >&2; exit 1; }
# Resolve the installed binaries before entering the sandbox, even under elan.
lean_bin=$(realpath "$(lean --print-prefix)/bin")
export PATH="$lean_bin:$PATH"
printf -v expected 'leanprover/lean4:v%s' "$(lean --version | sed -n 's/^Lean (version \([^,]*\),.*/\1/p')"
[[ $(cat lean-toolchain) == "$expected" ]] || { echo 'Lean toolchain differs from lean-toolchain.' >&2; exit 1; }
lake="$lean_bin/lake"
bwrap=$(command -v bwrap)
export COMPARATOR_BWRAP="$bwrap"
cpus=$(python3 - "${ORBITAL_COMPARATOR_JOBS:-4}" <<'PY'
import os
import sys

jobs = int(sys.argv[1])
if jobs < 1:
    sys.exit("ORBITAL_COMPARATOR_JOBS must be positive")
print(",".join(map(str, sorted(os.sched_getaffinity(0))[:jobs])))
PY
)
IFS=, read -ra cpu_ids <<< "$cpus"
export LEAN_NUM_THREADS=${#cpu_ids[@]}
bounded=(taskset -c "$cpus")

run_logged() {
  local label=$1
  shift
  printf 'Command:' > "$logs/$label.log"
  printf ' %q' "$@" >> "$logs/$label.log"
  printf '\n' >> "$logs/$label.log"
  local -a status
  if "$@" 2>&1 | tee -a "$logs/$label.log"; then
    status=("${PIPESTATUS[@]}")
  else
    status=("${PIPESTATUS[@]}")
  fi
  printf 'Exit status: %s (tee: %s)\n' "${status[0]}" "${status[1]}" | tee -a "$logs/$label.log"
  (( status[0] == 0 )) || return "${status[0]}"
  return "${status[1]}"
}

{
  date -u '+UTC start: %Y-%m-%dT%H:%M:%SZ'
  cat verification/source.json
  uname -sm
  lean --version
  "$lake" --version
  "$bwrap" --version
  printf 'CPU affinity: %s\n' "$cpus"
  sha256sum lean-toolchain lake-manifest.json lakefile.toml verification/source.json \
    OrbitalBeta/Draft/Definitions.lean comparators/{Challenge.lean,Solution.lean,comparator.json,lean4lean.json} \
    scripts/verify-comparator.sh
} > "$logs/environment.log"

python3 - <<'PY'
import json
from pathlib import Path

directory = Path("comparators")
primary = json.loads((directory / "comparator.json").read_text())
independent = json.loads((directory / "lean4lean.json").read_text())
if independent.pop("external_kernels") != {"lean4lean": ["lean4lean", "--import"]} or independent != primary:
    raise SystemExit("Comparator configurations do not check the same theorems with the same axioms")
PY

# Materialize the committed public and local dependency arrangement.
run_logged resolve "${bounded[@]}" "$lake" resolve-deps
python3 verification/check.py | tee "$logs/snapshot.log"

if (( build )); then
  run_logged build "${bounded[@]}" "$lake" --no-cache build
fi

launch=("${bounded[@]}")
if [[ ! -d /run/user ]]; then
  # Some container images omit this mount point. Supply it in a private outer
  # mount namespace; the real Comparator still creates its own bwrap sandbox.
  case "$repo/" in
    /tmp/*|/run/*) echo 'Move the checkout out of /tmp and /run for this mount layout.' >&2; exit 1 ;;
  esac
  mkdir -m 700 -p "$repo/.lake/comparator-tmp"
  launch+=("$bwrap" --ro-bind / / --tmpfs /run --dir /run/user
    --bind "$repo/.lake" "$repo/.lake" --bind "$repo/.lake/comparator-tmp" /tmp
    --dev-bind /dev /dev --proc /proc
    --unshare-user --die-with-parent --)
fi

config=comparators/comparator.json
options=()
case "$mode" in
  independent) config=comparators/lean4lean.json ;;
  paranoid) options+=(--paranoid) ;;
esac
run_logged "comparator-$mode" "${launch[@]}" "$lake" comparator --config "$config" "${options[@]}"
