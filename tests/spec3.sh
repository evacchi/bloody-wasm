#!/usr/bin/env bash
# Regenerates testdata/spectest/v3, the Wasm 3.0 spec suite, from a
# wazero-next checkout, whose build.sh compiled it with wasm-tools:
#
#   <from>/<group>/<name>/*.{json,wasm} ──▶ v3/<group>/*.{json,wasm}
#
# Usage: tests/spec3.sh [../wazero-next]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
FROM="$(cd "${1:-$ROOT/../wazero-next}" && pwd)/core/spectest/testdata"
OUT="$ROOT/testdata/spectest/v3"
mkdir -p "$OUT"

# The groups only: known-failures.txt and spectest.wasm are ours.
find "$OUT" -mindepth 1 -maxdepth 1 -type d -exec rm -rf {} +

for dir in "$FROM"/*/; do
    group="$(basename "$dir")"
    mkdir "$OUT/$group"
    find "$dir" -type f \( -name '*.json' -o -name '*.wasm' \) -exec cp {} "$OUT/$group/" \;
done

# Keep script paths relative to the spec repository.
find "$OUT" -name '*.json' -exec perl -pi -e 's|"source_filename":"[^"]*/(test/core/[^"]*)"|"source_filename":"$1"|' {} +
