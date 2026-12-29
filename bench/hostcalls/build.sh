#!/usr/bin/env bash
# Compiles each host-call program's benchmark.wat. They import bench.*
# host functions that only wasmbench provides; each checks its own
# result and traps on a wrong one.
#
#   CORPUS=bench/hostcalls bench/compare.sh A B 9
set -euo pipefail

for wat in "$(cd "$(dirname "$0")" && pwd)"/*/benchmark.wat; do
    wat2wasm "$wat" -o "${wat%.wat}.wasm"
done
