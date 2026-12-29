#!/usr/bin/env bash
# Fetches Sightglass programs, with their inputs, into out/sightglass.
#
#   bench/sightglass.sh
#
# A sparse clone at a pinned commit: only each benchmark's .wasm files
# and input files. Component-model and GC-proposal programs are left out:
# bloodywasm runs neither.
set -euo pipefail

REPO=https://github.com/bytecodealliance/sightglass
COMMIT=f0d2040f4b1c521be5b763241f5c3b1146efff97
BENCHMARKS=(
    blake3-scalar bz2 gcc-loops hashset libsodium meshoptimizer
    pulldown-cmark quicksort regex richards rust-compression
    rust-html-rewriter rust-json rust-protobuf spidermonkey sqlite3 tinygo
)

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/out/sightglass"

if [ ! -d "$DEST/.git" ]; then
    git clone --quiet --filter=blob:none --no-checkout "$REPO" "$DEST"
fi

# Non-cone patterns: per benchmark, its modules and its inputs.
patterns=()
for b in "${BENCHMARKS[@]}"; do
    patterns+=("/benchmarks/$b/*.wasm" "/benchmarks/$b/*input*")
done
git -C "$DEST" sparse-checkout set --no-cone "${patterns[@]}"
git -C "$DEST" checkout --quiet "$COMMIT"
echo "sightglass: $(ls "$DEST"/benchmarks/*/*.wasm | wc -l | tr -d ' ') modules in $DEST/benchmarks" >&2
