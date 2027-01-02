# Bloody Wasm

<img src="logo.svg" alt="Bloody Wasm logo" width="160">

A runtime for that *bloody* Wasm spec.

Slopped by clankers using [Blood](https://github.com/anomalyco/blood).

```sh
bloodywasm --mount ./data:/data app.wasm arg1 arg2
```

## Status

- **Wasm 2.0, SIMD included:** every spec test in binary format passes.
- **Wasm 3.0, in progress:** typed references, subtyping, recursive types, `call_ref`, tail calls, exceptions, structs, arrays, `i31`, casts, relaxed SIMD and extended constant expressions. `testdata/spectest/v3/known-failures.txt` lists what's left.
- **WASI preview 1:** args, environ, clocks, random, stdio and files. Programs built with Rust, C (wasi-libc, Zig) and TinyGo run.
- **Execution:** an interpreter over a register IR, and an arm64 and x86-64 JIT (macOS, Linux) that stamps out a hand-encoded template per op. Every function compiles. Integer, float, SIMD, memory and control ops run natively, as do calls, tail calls, `call_ref`, `call_indirect` through table 0, object allocation, field and element access and casts; for table ops, bulk array ops, `memory.init`, `data.drop`, `memory.grow` and host calls, native code exits to Blood, which serves the request and resumes it. On other hosts, everything is interpreted.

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
| `wasm` | Decoder, validator, compiler, store, interpreter, `Alloc` | nothing from the host |
| `jit` | arm64 and x86-64 backends: provide `wasm.Jit` | FFI (`rt.c`) |
| `vfs` | Namespace, ramfs, console, binds | `Stdio` |
| `hostfs` | Host directories, confined to their root | `Fs`, FFI |
| `wasip1` | WASI preview 1 over `wasm.Host` and `vfs` | `Stdio`, `Clock`, `Random` |
| `bloodywasm` | The CLI | all of the above |
| `spectest` | Spec test runner | `Fs` |
| `wasmbench` | Benchmark harness | `Fs` |

Code that keeps files in memory needs no FFI: only `hostfs` touches the host filesystem.

`wasm.Jit` defaults to `Jit.None`: nothing compiles. The CLI, `wasmbench` and `spectest` provide `jit.Native`.

Linear memories are allocated, grown and accessed through `wasm.Alloc`. Its default, `Alloc.Owned`, gives a memory just its length, so growing may move it. `jit.Heap` takes each memory's max (4 GiB without one) zeroed up front: address space only, as pages are committed when touched. Growing then neither moves nor copies.

### The register IR

Every Wasm value lives in a 64-bit frame slot: `[params | locals | operand stack]`. Validation assigns each stack position a fixed slot, so `i32.add` becomes `Bin{d, a, b}` over slots, with no pushes or pops. Calls overlap frames: the callee's frame starts at the caller's argument slots.

At instantiation, a module's ops are copied into the store's code array and patched with store addresses (functions, globals, tables, memories). This is the interpreter's version of copy-and-patch.

### The JIT

`jit.Native` turns each op into a hand-encoded arm64 or x86-64 template, copy-and-patch style: slot offsets and branch targets are holes. No object files. Native frames use the interpreter's slot layout, so the interpreter can run any single op of a native frame.

Pinned registers on arm64: x19 frame, x20 memory base, x21 memory end, x24 call depth left, x25 shadow-stack top, x26 exit address, x27 context; v8–v15 are SIMD scratch. On x86-64: rbx frame, r12 memory base, r14 shadow-stack top, r15 context; SIMD uses SSE4.1 at most. Everything else (memory length, globals, tables) is read from the context.

Return addresses live in a shadow stack Blood owns, not on the hardware stack. Native code can exit at any op and resume, as in wazero's compiler.

```
   call f ─▶ Jit.run ─▶ native code ─exit─┬─ JIT_OK: return
                ▲                         ├─ trap: fail
                │                         ├─ JIT_STEP: interpret one op
                └──────── resume ◀────────┴─ JIT_CALL: host, indirect or cross-instance
                                             call; or a native entry to branch to
```

`JIT_STEP` covers ops the backend lacks: tables, `memory.init`, `data.drop`, `memory.grow`, bulk array ops, `array.new` of `v128`s and casts to function types. Exceptions cost nothing until thrown: native code exits with `JIT_THROW`, and Blood walks its return addresses in `shadow`. The word before each names its call op, whose handler, if any, is where native code resumes. Native calls within an instance are direct branches; on arm64, callees beyond branch range go through veneers.

Structs and arrays live in one heap per store, as offsets in a byte buffer, never addresses. `wasm/collect.blood` marks and sweeps it when allocation runs out of budget; objects don't move. Native code allocates from a 32 KiB chunk of it and exits with `JIT_REFILL` when that is full. The roots are globals, tables, element segments, and every live slot, taken for a reference if it names an object. A host that keeps a reference between calls must `Store.hold` it.

### Embedding

A host provides its functions in one of two ways:

| | `Store.add_host_func` | `Store.add_served_func` |
|---|---|---|
| Runs in | a `wasm.Host` layer | the embedder, with the run paused |
| Gets | arguments and the caller's memory | arguments and the whole `Store` |
| May call Wasm | no | yes |
| Cost | lower | higher: `next` returns at every call |
| Example | `wasip1` | `jit/pause_tests.blood`, `bloody-mytunes` |

`Store.invoke` runs a function to its end. For served functions, step through a `Run` instead:

```blood
let run = store.start(f, args)
while true {
    match store.next(mut run)? {
        .Done(results) => return results,
        .Threw => fail wasm.trap(wasm.TRAP_EXCEPTION),
        .Call { id, args } => {
            // May start runs of its own; they must end before this answers.
            let results = serve(mut store, id, args)?
            store.answer(mut run, results)?
        }
    }
}
```

- `Store.throw` passes on the exception that ended a nested run, so Wasm can catch it across host frames.
- `Store.drop_run` gives up on a run, after a trap in a nested one.
- References are `u64`s. `wasm.host_ref(n)` makes an `externref` of any number; what it stands for is the host's business.
- A run can't pause in an interpreted function called from native code of another instance, or the reverse: that traps.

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
out/spectest --gc-stress        # the same, collecting garbage at every chance
```

`spectest` runs `testdata/spectest/v2`, the spec suite from [wazero](https://github.com/wazero/wazero), and `testdata/spectest/cases`: wazero's regression, engine and end-to-end cases (`tests/cases/SOURCE`), and SIMD lanes checked against a Python oracle (`tests/cases/simd_*.py`). Rebuild the cases with `tests/cases/build.sh`; it needs `wast2json`.

It also runs the Wasm 3.0 suite, `testdata/spectest/v3`. Each script must fail exactly as many commands as `known-failures.txt` says; after a fix, `tests/spec3-known.sh` rewrites the list.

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

CI runs them on x86-64 and on `ubuntu-24.04-arm` for every push to `main` and publishes the history to the `gh-pages` branch, under `bench/`, one history per runner CPU model: runners of one label differ up to 2x.

Kernels alone mislead: to judge a change, compare two builds over 88 full [Sightglass](https://github.com/bytecodealliance/sightglass) programs (bz2, regex, sqlite3, SpiderMonkey, libsodium, ...). Runs alternate between the builds; programs too noisy to judge are flagged and left out of the geometric mean.

```sh
bench/sightglass.sh                                     # fetches into out/sightglass
bench/compare.sh out/wasmbench-before out/wasmbench 5   # A, B, runs each
```

Host calls have their own corpus: `bench/hostcalls` (identity, arithmetic, `call_indirect` to an import, mixed with memory and global traffic, guest memory written by the host, `memory.grow`). `wasmbench` provides their `bench` host functions; each program checks its own result.

```sh
CORPUS=bench/hostcalls bench/compare.sh out/wasmbench-before out/wasmbench 9
```

## License

[Apache 2.0](LICENSE).
