# Bloody Wasm

<img src="logo.svg" alt="Bloody Wasm logo" width="160">

A runtime for that *bloody* Wasm spec.

Slopped by clankers using [Blood](https://github.com/anomalyco/blood).

```sh
bloodywasm --mount ./data:/data app.wasm arg1 arg2
```

## Status

- **Wasm 2.0, SIMD included:** every spec test in binary format passes.
- **WASI preview 1:** args, environ, clocks, random, stdio and files. Programs built with Rust, C (wasi-libc, Zig) and TinyGo run.
- **Execution:** an interpreter over a register IR, and an arm64 and x86-64 JIT (macOS, Linux) that stamps out a hand-encoded template per op. Every function compiles, unless a branch is out of arm64 range: integer, float, memory and control ops run natively; for other ops, host calls and `call_indirect`, native code exits to Blood, which serves the request and resumes it. On other hosts, everything is interpreted.

## How it works

```
             .wasm
               │
   wasm        ▼
   ┌─────────────────────────────────────────────────────────┐
   │ decode ─▶ validate + lower ─▶ register ops (per func)   │
   │                                    │ instantiate:       │
   │                                    ▼ copy + patch       │
   │ Store: one code array, funcs, tables, memories, globals │
   │ exec:  switch interpreter over 64-bit frame slots,      │
   │        or native code, which exits back to it           │
   └───────────────┬───────────────────────────────────────┬─┘
                   │ wasm.Host service (imports)           │ wasm.Jit service
   wasip1          ▼                          jit          ▼
   ┌────────────────────────────────────────────────┐ ┌──────────────────────┐
   │ WASI preview1 calls ─▶ fd table ─▶ vfs handles │ │ op ─▶ native template│
   └───────────────┬────────────────────────────────┘ │ installed with mmap  │
                   │                                  └──────────────────────┘
   vfs             ▼               a Plan 9 / Wanix-style namespace
   ┌────────────────────────────────────────────────┐
   │ /      #ramfs     in memory                    │
   │ /dev   #cons      stdin, stdout, stderr        │
   │ /data  host dir ──▶ vfs.HostIo ──▶ hostfs.Live │
   └────────────────────────────────────────────────┘
                         (openat + O_NOFOLLOW, confined)
```

Each layer only talks to the one below it:

| Package | What | Needs |
|---|---|---|
| `wasm` | Decoder, validator, compiler, store, interpreter | nothing from the host |
| `jit` | arm64 and x86-64 backends: provide `wasm.Jit` | FFI (`rt.c`) |
| `vfs` | Namespace, ramfs, console, binds | `Stdio` |
| `hostfs` | Host directories, confined to their root | `Fs`, FFI |
| `wasip1` | WASI preview 1 over `wasm.Host` and `vfs` | `Stdio`, `Clock`, `Random` |
| `bloodywasm` | The CLI | all of the above |
| `spectest` | Spec test runner | `Fs` |
| `wasmbench` | Benchmark harness | `Fs` |

Code that keeps files in memory needs no FFI: only `hostfs` touches the host filesystem.

`wasm.Jit` defaults to `Jit.None`: nothing compiles. The CLI, `wasmbench` and `spectest` provide `jit.Native`.

### The register IR

Every Wasm value lives in a 64-bit frame slot: `[params | locals | operand stack]`. Validation assigns each stack position a fixed slot, so `i32.add` becomes `Bin{d, a, b}` over slots, with no pushes or pops. Calls overlap frames: the callee's frame starts at the caller's argument slots.

At instantiation, a module's ops are copied into the store's code array and patched with store addresses (functions, globals, tables, memories). This is the interpreter's version of copy-and-patch.

### The JIT

`jit.Native` turns each op into a hand-encoded arm64 or x86-64 template, copy-and-patch style: slot offsets and branch targets are holes. No object files. Native frames use the interpreter's slot layout, so the interpreter can run any single op of a native frame.

Pinned registers: x19 frame, x20 memory base, x21 memory length, x22 globals, x23 slot limit, x24 call depth left, x25 shadow-stack top, x26 exit address, x27 context.

Return addresses live in a shadow stack Blood owns, not on the hardware stack. Native code can exit at any op and resume, as in wazero's compiler.

```
   call f ─▶ Jit.run ─▶ native code ─exit─┬─ JIT_OK: return
                ▲                         ├─ trap: fail
                │                         ├─ JIT_STEP: interpret one op
                └──────── resume ◀────────┴─ JIT_CALL: host, indirect or cross-instance
                                             call; or a native entry to branch to
```

`JIT_STEP` covers ops the backend lacks: SIMD, tables, bulk memory, `memory.grow` and others. Native calls within an instance are direct branches.

## Build

You need [Blood](https://github.com/anomalyco/blood) 0.0.25 and Clang 16 or newer.

```sh
blood build bloodywasm.main --release -o out/bloodywasm
```

## Run

```sh
bloodywasm [--env KEY=value]... [--mount HOST[:GUEST]]... FILE.wasm [ARGS...]
```

- The guest sees an in-memory `/`, the console at `/dev`, and each `--mount`. `/` is preopened.
- `--mount HOST` without `:GUEST` mounts at `/`.
- The exit status is the guest's `proc_exit` status.

```sh
bloodywasm --mount "$PWD:/work" cat.wasm /work/README.md
```

## Test

```sh
blood test                      # unit tests
blood lint
blood build spectest.main --release -o out/spectest
out/spectest                    # the whole Wasm 2.0 spec suite, with the JIT
out/spectest --interp           # the same, interpreter only
```

The spec suite in `testdata/spectest` comes from [wazero](https://github.com/wazero/wazero).

The Go, TinyGo and Zig standard-library tests, set up as in wazero's stdlibs suite, run nightly on CI. Building them needs the three toolchains:

```sh
tests/stdlibs/build.sh          # into out/stdlibs; or: build.sh go tinygo zig
tests/stdlibs/run.sh            # fails on anything not in known-failures.txt
```

## Benchmarks

The 16 [wasm-score](https://github.com/bytecodealliance/wasm-score) shootout workloads, timed with the Sightglass protocol: only the region between `bench.start` and `bench.end` counts. 

```sh
blood build wasmbench.main --release -o out/wasmbench
bench/run.sh 3 0                # iterations, warmup; writes results/
```

CI runs them on x86-64 and on `ubuntu-24.04-arm` for every push to `main` and publishes the history to the `gh-pages` branch, under `bench/`.

Kernels alone mislead: to judge a change, compare two builds over 88 full [Sightglass](https://github.com/bytecodealliance/sightglass) programs (bz2, regex, sqlite3, SpiderMonkey, libsodium, ...). Runs alternate between the builds; programs too noisy to judge are flagged and left out of the geometric mean.

```sh
bench/sightglass.sh                                     # fetches into out/sightglass
bench/compare.sh out/wasmbench-before out/wasmbench 5   # A, B, runs each
```

## License

[Apache 2.0](LICENSE).
