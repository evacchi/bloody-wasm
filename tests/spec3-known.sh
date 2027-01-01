#!/usr/bin/env bash
# Rewrites testdata/spectest/v3/known-failures.txt from a fresh run of
# out/spectest. Review the diff: counts should only shrink, but for v2
# entries, where 3.0 accepts what 2.0 rejected.
set -euo pipefail

cd "$(dirname "$0")/.."
OUT=testdata/spectest/v3/known-failures.txt
LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

# Failures are expected here: the list is stale.
out/spectest > "$LOG" || true

# `<path>/<group>/<name>.json: pass P fail F skip S`, or `known K` for F.
awk '$1 ~ /\.json:$/ && $2 == "pass" && ($4 == "fail" || $4 == "known") && $5 > 0 {
    n = split(substr($1, 1, length($1) - 1), path, "/")
    print path[n - 1] "/" path[n], $5
}' "$LOG" > "$OUT"
wc -l "$OUT"
