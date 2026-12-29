#!/usr/bin/env bash
# Runs the standard-library tests built by build.sh under bloodywasm.
#
#   tests/stdlibs/run.sh [SUITE...]       # go tinygo zig; default all
#
# Fails on a failure not in known-failures.txt, on a known failure that
# now passes, and on a crash or timeout. Logs go to out/stdlibs/logs.
#
# Guest setup follows wazero's stdlibs test: Go and TinyGo see the host
# root at / and start in the package's source dir; Zig sees an empty /.
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
OUT="$ROOT/out/stdlibs"
LOGS="$OUT/logs"
BIN=${BIN:-$ROOT/out/bloodywasm}
TIMEOUT=${TIMEOUT:-600}
KNOWN="$HERE/known-failures.txt"

# Host-specific tests wazero skips too: they expect a sysdir and symlinks
# the mount does not provide.
GO_SKIP='TestFileReaddir/sysdir|TestFileReadDir/sysdir|TestFileReaddirnames/sysdir|TestRootLinkFrom/symlink|TestRootLinkFrom/symlink_dotdot_slash|TestRootLinkFrom/symlink_dotdot_dotdot_slash|TestRootLinkFrom/symlink_chain|TestRootLinkFrom/symlink_cycle|TestRootLinkFrom/relative_symlink|TestRootLinkFrom/symlink_chain_escapes'

mkdir -p "$LOGS"
problems=0

# report SUITE PKG EXIT LOG: compares a Go-style test log to the known
# failures of SUITE PKG.
report() {
    local suite=$1 pkg=$2 code=$3 log=$4 failed expected
    failed=$(grep -E '^--- FAIL: ' "$log" | awk '{print $3}' | sort -u)
    expected=$(awk -v s="$suite" -v p="$pkg" '$1 == s && $2 == p {print $3}' "$KNOWN" | sort -u)

    if [ "$failed" != "$expected" ]; then
        echo "FAIL $suite $pkg: failed [$(echo $failed)], expected [$(echo $expected)]"
        problems=$((problems + 1))
        return
    fi
    # Exit 0 or 1 with only expected failures; anything else is a crash.
    if [ "$code" -ne 0 ] && { [ -z "$expected" ] || [ "$code" -ne 1 ]; }; then
        echo "FAIL $suite $pkg: exit $code ($(tail -1 "$log" | cut -c1-100))"
        problems=$((problems + 1))
        return
    fi
    echo "ok   $suite $pkg"
}

# Go and TinyGo binaries: <pkg with / as _>.test, run in the package's
# source dir: GOROOT/src/<pkg>, else TinyGo's own (internal/itoa).
run_go_like() {
    local suite=$1 roots f name pkg dir start code
    roots="$(go env GOROOT)/src"
    if [ "$suite" = tinygo ]; then
        roots="$roots $(tinygo env TINYGOROOT)/src"
    fi
    for f in "$OUT/$suite"/*.test; do
        name=$(basename "$f" .test)
        pkg=$(echo "$name" | tr _ /)
        for r in $roots; do
            dir="$r/$pkg"
            if [ -d "$dir" ]; then
                break
            fi
        done
        start=$SECONDS
        (cd "$dir" && timeout "$TIMEOUT" "$BIN" --mount /:/ --env "PWD=$dir" \
            --env GOWASIRUNTIME=wazero "$f" -test.short -test.v "-test.skip=$GO_SKIP") \
            > "$LOGS/$suite-$name.log" 2>&1
        code=$?
        printf '%4ss ' $((SECONDS - start))
        report "$suite" "$pkg" "$code" "$LOGS/$suite-$name.log"
    done
}

run_go() { run_go_like go; }
run_tinygo() { run_go_like tinygo; }

# Zig's runner prints "N passed; M skipped; K failed." to stderr.
run_zig() {
    local root="$OUT/zig-root" log="$LOGS/zig.log" start code summary
    rm -rf "$root"
    mkdir -p "$root"
    start=$SECONDS
    (cd "$OUT/zig" && timeout "$TIMEOUT" "$BIN" --mount "$root:/" test.wasm) > "$log" 2>&1
    code=$?
    summary=$(grep -E '^[0-9]+ passed;' "$log")
    printf '%4ss ' $((SECONDS - start))
    if [ "$code" -ne 0 ] || ! echo "$summary" | grep -q ' 0 failed'; then
        echo "FAIL zig std: exit $code, ${summary:-no summary}"
        problems=$((problems + 1))
        return
    fi
    echo "ok   zig std: $summary"
}

for suite in "${@:-go tinygo zig}"; do
    for s in $suite; do
        "run_$s"
    done
done

if [ "$problems" -ne 0 ]; then
    echo "$problems unexpected results; logs in $LOGS"
    exit 1
fi
