#!/usr/bin/env bash
# A/B of two wasmbench builds over the Sightglass programs.
#
#   bench/compare.sh BIN_A BIN_B [RUNS]
#
# Runs alternate A, B per program, so drift on the machine hits both;
# each run is one process timing its _start. Prints per-program medians,
# B/A, and the geometric mean of B/A (bench/compare.py). Fetch the
# programs first with bench/sightglass.sh. CORPUS=bench/hostcalls
# compares the host-call programs instead.
set -euo pipefail

if [ $# -lt 2 ]; then
    echo "usage: bench/compare.sh BIN_A BIN_B [RUNS]" >&2
    exit 1
fi
A="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
B="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"
RUNS=${3:-5}
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CORPUS="$(cd "${CORPUS:-$ROOT/out/sightglass/benchmarks}" && pwd)"

# Too slow for an A/B (argon2, scrypt: seconds each).
SKIP='pwhash_argon2|pwhash_scrypt$'

# Prints one run's ms, or nan if it failed.
one() {
    local bin=$1 wasm=$2 dir
    dir=$(dirname "$wasm")
    (cd "$dir" && "$bin" "$wasm" 1 0 "$dir" 2>/dev/null) \
        | python3 -I -c 'import json, sys
try: print(json.loads(sys.stdin.read().splitlines()[-1])["median_ns"] / 1e6)
except Exception: print("nan")'
}

for wasm in "$CORPUS"/*/*.wasm; do
    name=$(basename "$(dirname "$wasm")")/$(basename "$wasm" .wasm)
    if echo "$name" | grep -Eq "$SKIP"; then
        continue
    fi
    ta=""
    tb=""
    for _ in $(seq "$RUNS"); do
        ta="$ta $(one "$A" "$wasm")"
        tb="$tb $(one "$B" "$wasm")"
    done
    echo "$name|$ta|$tb"
done | python3 -I "$ROOT/bench/compare.py"
