#!/usr/bin/env bash
# Builds the standard-library test binaries into out/stdlibs.
#
#   tests/stdlibs/build.sh [SUITE...]     # go tinygo zig; default all
#
# Needs the suite's toolchain on PATH. Zig's tests read their own source
# tree's testdata, which binary releases lack: the matching source is
# fetched into out/stdlibs/zig-src.
#
#   out/stdlibs/go/<pkg>.test       GOOS=wasip1 go test -c
#   out/stdlibs/tinygo/<pkg>.test   tinygo test -target wasip1 -c
#   out/stdlibs/zig/test.wasm       zig test std.zig, wasm32-wasi
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
OUT="$ROOT/out/stdlibs"
# shellcheck source=packages.sh
. "$HERE/packages.sh"

# encoding/hex -> encoding_hex
binary_name() { echo "$1" | tr / _; }

build_go() {
    mkdir -p "$OUT/go"
    cd "$(go env GOROOT)/src"
    for p in $GO_PACKAGES; do
        if [ ! -d "./$p" ]; then
            continue
        fi
        GOOS=wasip1 GOARCH=wasm go test -c -o "$OUT/go/$(binary_name "$p").test" "./$p"
    done
}

build_tinygo() {
    local out
    mkdir -p "$OUT/tinygo"
    for p in $TINYGO_PACKAGES; do
        # Some listed packages have no tests: tinygo refuses them.
        if out=$(tinygo test -target wasip1 -c -o "$OUT/tinygo/$(binary_name "$p").test" "$p" 2>&1); then
            continue
        fi
        if [ "$out" = "no test files" ]; then
            continue
        fi
        echo "$out" >&2
        return 1
    done
}

build_zig() {
    local version src
    version=$(zig version)
    src="$OUT/zig-src"
    if [ "$(cat "$src/VERSION" 2>/dev/null)" != "$version" ]; then
        rm -rf "$src"
        mkdir -p "$src"
        curl -fsSL "https://ziglang.org/download/$version/zig-$version.tar.xz" \
            | tar -xJ -C "$src" --strip-components=1 "zig-$version/lib"
        echo "$version" > "$src/VERSION"
    fi
    mkdir -p "$OUT/zig"
    cd "$src"
    zig test --test-no-exec -target wasm32-wasi --zig-lib-dir lib lib/std/std.zig \
        -femit-bin="$OUT/zig/test.wasm"
}

for suite in "${@:-go tinygo zig}"; do
    for s in $suite; do
        echo "--- building $s" >&2
        "build_$s"
    done
done
