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
- **Execution:** an interpreter over a register IR, and an arm64 JIT that stamps out a hand-encoded template per op. Every function compiles: integer, memory and control ops run natively; for other ops, host calls and `call_indirect`, native code exits to Blood, which serves the request and resumes it.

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
   │ exec:  switch interpreter over 64-bit frame slots       │
   └───────────────┬─────────────────────────────────────────┘
                   │ wasm.Host service (imports)
   wasip1          ▼
   ┌──────────────────────────────────────────────────────┐
   │ WASI preview1 calls ─▶ fd table ─▶ vfs handles       │
   └───────────────┬──────────────────────────────────────┘
                   │
   vfs             ▼               a Plan 9 / Wanix-style namespace
   ┌──────────────────────────────────────────────────────┐
   │ /      #ramfs     in memory                          │
   │ /dev   #cons      stdin, stdout, stderr              │
   │ /data  host dir ──▶ vfs.HostIo ──▶ hostfs.Live       │
   └──────────────────────────────────────────────────────┘
                         (openat + O_NOFOLLOW, confined)
```

Each layer only talks to the one below it:

| Package | What | Needs |
|---|---|---|
| `wasm` | Decoder, validator, compiler, store, interpreter | nothing from the host |
| `jit` | arm64 backend behind `wasm.Jit` | FFI |
| `vfs` | Namespace, ramfs, console, binds | `Stdio` |
| `hostfs` | Host directories, confined to their root | `Fs`, FFI |
| `wasip1` | WASI preview 1 over `wasm.Host` and `vfs` | `Stdio`, `Clock`, `Random` |
| `bloodywasm` | The CLI | all of the above |
| `spectest` | Spec test runner | `Fs` |
| `wasmbench` | Benchmark harness | `Fs` |

Code that keeps files in memory needs no FFI: only `hostfs` touches the host filesystem.

### The register IR

Every Wasm value lives in a 64-bit frame slot: `[params | locals | operand stack]`. Validation assigns each stack position a fixed slot, so `i32.add` becomes `Bin{d, a, b}` over slots, with no pushes or pops. Calls overlap frames: the callee's frame starts at the caller's argument slots.

At instantiation, a module's ops are copied into the store's code array and patched with store addresses (functions, globals, tables, memories). This is the interpreter's version of copy-and-patch.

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

## Benchmarks

The 16 [wasm-score](https://github.com/bytecodealliance/wasm-score) shootout workloads, timed with the Sightglass protocol: only the region between `bench.start` and `bench.end` counts. 

```sh
blood build wasmbench.main --release -o out/wasmbench
bench/run.sh 3 0                # iterations, warmup; writes results/
```

CI runs them on x86-64, where everything is interpreted, and on `ubuntu-24.04-arm` for every push to `main` and publishes the history to the `gh-pages` branch, under `bench/`.

## License

[Apache 2.0](LICENSE).
