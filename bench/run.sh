#!/usr/bin/env bash
# Runs every shootout benchmark under wasmbench.
#
#   bench/run.sh [ITERATIONS] [WARMUP]
#
# Writes results/<name>.json (one per benchmark, reference
# format) and results/benchmark.json (github-action-benchmark format).
set -euo pipefail

ITERATIONS=${1:-3}
WARMUP=${2:-0}
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$ROOT/out/wasmbench"
RESULTS="$ROOT/results"

mkdir -p "$RESULTS"
rm -f "$RESULTS"/*.json

for wasm in "$ROOT"/bench/wasm/*.wasm; do
    name=$(basename "$wasm" .wasm)
    echo "--- $name" >&2
    "$BIN" "$wasm" "$ITERATIONS" "$WARMUP" > "$RESULTS/$name.json"
done

python3 -I "$ROOT/bench/to_action.py" "$RESULTS"/shootout-*.json > "$RESULTS/benchmark.json"
