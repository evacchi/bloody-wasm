#!/usr/bin/env bash
# Regenerates testdata/spectest/cases from tests/cases: each *.py
# prints a wast script, each *.wast is one already; wast2json compiles
# them for spectest, which runs testdata/spectest/cases by default.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
OUT="$SRC/../../testdata/spectest/cases"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"

rm -f "$OUT"/*.json "$OUT"/*.wasm
for py in "$SRC"/*.py; do
    python3 -I "$py" > "$TMP/$(basename "$py" .py).wast"
done
cp "$SRC"/*.wast "$TMP"/ 2>/dev/null || true

for w in "$TMP"/*.wast; do
    name="$(basename "$w" .wast)"
    # From $TMP, so the json names the script without a temp path.
    # wast2json can't read all of Wasm 3.0.
    case "$name" in
    gc* | tail_wide | wazero_issues) (cd "$TMP" && wasm-tools json-from-wast "$name.wast" --wasm-dir "$OUT" -o "$OUT/$name.json") ;;
    *) (cd "$TMP" && wast2json "$name.wast" -o "$OUT/$name.json") ;;
    esac

    # wast2json drops the commas between result types of a trapping
    # multi-value call: [{"type": "i32"}{"type": "i32"}].
    perl -pi -e 's/\}\{/}, {/g' "$OUT/$name.json"
done
