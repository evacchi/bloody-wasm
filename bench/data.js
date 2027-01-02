window.BENCHMARK_DATA = {
  "lastUpdate": 1798899970796,
  "repoUrl": "https://github.com/evacchi/bloody-wasm",
  "entries": {
    "bloodywasm interpreter (x86-64)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "fb97998bb3b7a0b83c934fd321762e9f3cb6f148",
          "message": "Make native code resumable\n\nNative code now keeps its return addresses in a shadow stack Blood\nowns, and its state in a context. It can therefore exit at any point\nand be resumed, as wazero's compiler does.\n\nThat lifts the whole-function limit: every function compiles. An op\nthe backend lacks exits for one interpreter step; host calls,\ncall_indirect and calls across instances exit for Blood to perform\nthe call, or to hand back a native entry to call directly.\n\nShootout benchmarks run 1.3x (random, float-bound) to 7.6x (matrix)\nfaster than the interpreter.",
          "timestamp": "2026-12-28T17:20:18+01:00",
          "tree_id": "56a880e1fea5244b7f7684ac5668c9d25406662b",
          "url": "https://github.com/evacchi/bloody-wasm/commit/fb97998bb3b7a0b83c934fd321762e9f3cb6f148"
        },
        "date": 1798476823605,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 8538.029,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 8532.1, 8538.0, 8555.9"
          },
          {
            "name": "shootout-ctype",
            "value": 14957.529,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 14954.4, 14957.5, 14958.1"
          },
          {
            "name": "shootout-ed25519",
            "value": 150733.895,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 150706.7, 150733.9, 150741.1"
          },
          {
            "name": "shootout-fib2",
            "value": 29542.831,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 29529.9, 29542.8, 29547.3"
          },
          {
            "name": "shootout-gimli",
            "value": 104.165,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 103.9, 104.2, 104.3"
          },
          {
            "name": "shootout-heapsort",
            "value": 21641.098,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 21634.8, 21641.1, 21655.0"
          },
          {
            "name": "shootout-keccak",
            "value": 234.372,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 234.0, 234.4, 238.2"
          },
          {
            "name": "shootout-matrix",
            "value": 10963.74,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10940.8, 10963.7, 10966.4"
          },
          {
            "name": "shootout-memmove",
            "value": 24.307,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 24.3, 24.3, 24.5"
          },
          {
            "name": "shootout-minicsv",
            "value": 17399.192,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17388.6, 17399.2, 17411.4"
          },
          {
            "name": "shootout-random",
            "value": 806.535,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 805.9, 806.5, 808.2"
          },
          {
            "name": "shootout-seqhash",
            "value": 195182.582,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 195171.4, 195182.6, 195251.3"
          },
          {
            "name": "shootout-sieve",
            "value": 17532.764,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17531.3, 17532.8, 17568.4"
          },
          {
            "name": "shootout-switch",
            "value": 555.993,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 555.2, 556.0, 556.5"
          },
          {
            "name": "shootout-xblabla20",
            "value": 50.026,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 49.9, 50.0, 50.3"
          },
          {
            "name": "shootout-xchacha20",
            "value": 83.816,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 83.8, 83.8, 83.8"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "e7cd80b15a27d08feb17ded8b2e8ca314b51bb92",
          "message": "Track constants and drop popped temporaries\n\nConst ops now record a slot's value instead of emitting code. Adds,\nsubtracts, compares and shifts by a small constant use immediate\nforms, and a branch on a known condition folds to a jump or to\nnothing. Wider constants are built once into a cache register.\n\nConstant tracking alone made switch 20% slower: operand-stack\ntemporaries, dead once popped, were still written back at every\nbranch, now with a movz each. A slot above the locals is dead once an\nop pops it, so the cache forgets it instead. Copies and a select's\ncondition, which v128 select reads twice, only peek.\n\nA differential test checks the folded forms against the\ninterpreter's numerics. Benchmarks are up to 23% faster; none is\nslower.",
          "timestamp": "2026-12-28T17:49:09+01:00",
          "tree_id": "1be81e348ffa0128d1350e327ca2c321f02abfb2",
          "url": "https://github.com/evacchi/bloody-wasm/commit/e7cd80b15a27d08feb17ded8b2e8ca314b51bb92"
        },
        "date": 1798480589803,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 20269.81,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 20201.5, 20269.8, 20685.1"
          },
          {
            "name": "shootout-ctype",
            "value": 18988.66,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 18960.6, 18988.7, 18995.9"
          },
          {
            "name": "shootout-ed25519",
            "value": 311202.314,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 309610.2, 311202.3, 311268.6"
          },
          {
            "name": "shootout-fib2",
            "value": 40133.94,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 39943.8, 40133.9, 40213.3"
          },
          {
            "name": "shootout-gimli",
            "value": 258.555,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 258.3, 258.6, 258.9"
          },
          {
            "name": "shootout-heapsort",
            "value": 30698.522,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 30685.1, 30698.5, 31534.5"
          },
          {
            "name": "shootout-keccak",
            "value": 668.174,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 667.8, 668.2, 668.2"
          },
          {
            "name": "shootout-matrix",
            "value": 14307.407,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 14167.9, 14307.4, 14314.7"
          },
          {
            "name": "shootout-memmove",
            "value": 33.682,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 33.5, 33.7, 33.9"
          },
          {
            "name": "shootout-minicsv",
            "value": 24288.409,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 23949.0, 24288.4, 24471.0"
          },
          {
            "name": "shootout-random",
            "value": 1452.58,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1451.4, 1452.6, 1483.2"
          },
          {
            "name": "shootout-seqhash",
            "value": 321538.313,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 313391.8, 321538.3, 322185.3"
          },
          {
            "name": "shootout-sieve",
            "value": 23560.164,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 23462.0, 23560.2, 23671.5"
          },
          {
            "name": "shootout-switch",
            "value": 730.945,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 727.2, 730.9, 736.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 75.003,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 72.7, 75.0, 75.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 149.752,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.4, 149.8, 150.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "2d2f2711a68affebeb77896edf7cac06c0594121",
          "message": "Fix POSIX path cases found by Go's os tests\n\n- #cons gains null: reads end at once, writes are discarded. Go\n  opens /dev/null, and /dev is #cons.\n- A trailing slash follows a link in the last component: \"link/\"\n  names a directory.\n- O_CREAT|O_EXCL never follows a link, so a dangling one is EEXIST\n  rather than created through.\n- Removing \".\" is EINVAL and \"..\" ENOTEMPTY, instead of removing\n  the directory under another name.\n\nGo's wasip1 os tests now pass, as do the other 59 packages wazero\nbenchmarks.",
          "timestamp": "2026-12-28T18:52:37+01:00",
          "tree_id": "82170b00659e76404281286fe27701fea0a8491c",
          "url": "https://github.com/evacchi/bloody-wasm/commit/2d2f2711a68affebeb77896edf7cac06c0594121"
        },
        "date": 1798482178699,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 6140.756,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6111.5, 6140.8, 6315.9"
          },
          {
            "name": "shootout-ctype",
            "value": 10828.28,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10685.7, 10828.3, 10842.0"
          },
          {
            "name": "shootout-ed25519",
            "value": 111820.871,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 111594.6, 111820.9, 112109.1"
          },
          {
            "name": "shootout-fib2",
            "value": 23707.761,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 23490.1, 23707.8, 23796.1"
          },
          {
            "name": "shootout-gimli",
            "value": 70.267,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 69.7, 70.3, 70.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 15905.782,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 15649.3, 15905.8, 15944.6"
          },
          {
            "name": "shootout-keccak",
            "value": 131.763,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 131.4, 131.8, 132.1"
          },
          {
            "name": "shootout-matrix",
            "value": 7906.663,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7880.0, 7906.7, 8141.3"
          },
          {
            "name": "shootout-memmove",
            "value": 16.287,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.2, 16.3, 16.3"
          },
          {
            "name": "shootout-minicsv",
            "value": 12856.019,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 12787.1, 12856.0, 12931.9"
          },
          {
            "name": "shootout-random",
            "value": 561.894,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 553.3, 561.9, 570.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 150040.302,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 147996.6, 150040.3, 152769.4"
          },
          {
            "name": "shootout-sieve",
            "value": 11848.036,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 11342.9, 11848.0, 12110.9"
          },
          {
            "name": "shootout-switch",
            "value": 388.173,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 387.1, 388.2, 389.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 39.392,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 33.3, 39.4, 54.3"
          },
          {
            "name": "shootout-xchacha20",
            "value": 60.191,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 60.1, 60.2, 60.8"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "efba0c4e161bae431e744e3301403c4ecabfdb83",
          "message": "Add an x86-64 JIT backend\n\nThe same design as arm64: per-op templates over frame slots, the\nregister cache with constants, a shadow stack for return addresses,\nand resumable exits for ops it lacks, host and indirect calls.\namd64.blood reuses arm64.blood's shared types; its encoder and cache\nare its own.\n\nNative code never touches the hardware stack, so bw_jit_enter calls\nit and an exit is a ret. Only the frame, memory base, shadow stack and\ncontext are pinned (rbx, r12, r14, r15); memory length, globals, the\nslot limit and the call depth are read from the context. Calls are\nrel32, so every function compiles. Scalar f32/f64 min and max exit to\nthe interpreter: minss/maxss differ from Wasm on NaN and zeros.\n\nRt.arch picks the backend at run time. CI now runs on x86-64 too.\n\nUnder Rosetta, the spec suite, Zig's std tests and the 60 Go wasip1\npackages pass.",
          "timestamp": "2026-12-28T19:08:46+01:00",
          "tree_id": "4ff55dab591df0008389800595b6785cec518f90",
          "url": "https://github.com/evacchi/bloody-wasm/commit/efba0c4e161bae431e744e3301403c4ecabfdb83"
        },
        "date": 1798482469607,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 308.022,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 307.9, 308.0, 316.9"
          },
          {
            "name": "shootout-ctype",
            "value": 654.949,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 654.4, 654.9, 656.1"
          },
          {
            "name": "shootout-ed25519",
            "value": 12812.395,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 12790.0, 12812.4, 12823.7"
          },
          {
            "name": "shootout-fib2",
            "value": 1795.186,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1794.7, 1795.2, 1795.2"
          },
          {
            "name": "shootout-gimli",
            "value": 5.286,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 7.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1721.955,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1720.6, 1722.0, 1722.8"
          },
          {
            "name": "shootout-keccak",
            "value": 19.25,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 19.2, 19.2, 19.3"
          },
          {
            "name": "shootout-matrix",
            "value": 466.112,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 465.4, 466.1, 466.6"
          },
          {
            "name": "shootout-memmove",
            "value": 18.63,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 18.6, 18.6, 18.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 1222.314,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1221.7, 1222.3, 1225.2"
          },
          {
            "name": "shootout-random",
            "value": 184.775,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.8, 184.8, 184.8"
          },
          {
            "name": "shootout-seqhash",
            "value": 10236.635,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10232.5, 10236.6, 10269.4"
          },
          {
            "name": "shootout-sieve",
            "value": 852.557,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 850.6, 852.6, 854.3"
          },
          {
            "name": "shootout-switch",
            "value": 65.803,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 65.7, 65.8, 66.0"
          },
          {
            "name": "shootout-xblabla20",
            "value": 3.067,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.1, 3.1, 3.1"
          },
          {
            "name": "shootout-xchacha20",
            "value": 4.192,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4.2, 4.2, 4.4"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "0839493b6c0efbc99c71030d71d62f371fbd639b",
          "message": "Fold memory offsets into loads and stores\n\narm64 pins the memory end instead of its length: one add with uxtw\nforms base + address, and the offset rides in the access's immediate.\nx86-64 uses a [r12 + rax + disp32] operand. Both drop the separate\noffset add.",
          "timestamp": "2026-12-28T19:24:15+01:00",
          "tree_id": "f0892bf4e23c663aed556432d3d4420f4b947f7a",
          "url": "https://github.com/evacchi/bloody-wasm/commit/0839493b6c0efbc99c71030d71d62f371fbd639b"
        },
        "date": 1798482724393,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 270.709,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 270.6, 270.7, 275.0"
          },
          {
            "name": "shootout-ctype",
            "value": 566.152,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 565.1, 566.2, 566.2"
          },
          {
            "name": "shootout-ed25519",
            "value": 10113.454,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10104.3, 10113.5, 10169.6"
          },
          {
            "name": "shootout-fib2",
            "value": 1330.372,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1330.3, 1330.4, 1345.5"
          },
          {
            "name": "shootout-gimli",
            "value": 4.504,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4.5, 4.5, 4.5"
          },
          {
            "name": "shootout-heapsort",
            "value": 1528.196,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1527.5, 1528.2, 1528.9"
          },
          {
            "name": "shootout-keccak",
            "value": 16.737,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.7, 16.7, 16.8"
          },
          {
            "name": "shootout-matrix",
            "value": 376.009,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 376.0, 376.0, 376.2"
          },
          {
            "name": "shootout-memmove",
            "value": 16.433,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.3, 16.4, 16.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 805.999,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 805.0, 806.0, 808.1"
          },
          {
            "name": "shootout-random",
            "value": 162.099,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 162.1, 162.1, 162.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 7933.236,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7927.5, 7933.2, 7942.6"
          },
          {
            "name": "shootout-sieve",
            "value": 656.718,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 656.1, 656.7, 656.8"
          },
          {
            "name": "shootout-switch",
            "value": 58.12,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 58.1, 58.1, 58.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 2.402,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.4, 2.4, 2.4"
          },
          {
            "name": "shootout-xchacha20",
            "value": 3.449,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "ae020615d769dcabdabd6bf9487d0792130960ec",
          "message": "Defer local.get copies and reuse bounds checks\n\nlocal.get copied each local into a fresh operand-stack slot, so every\nuse paid a mov, and a load's address was a new slot each time: no\nbounds check could be reused.\n\nA local.get into a stack slot now records an alias: reads of the slot\nread the local's register, and emit nothing. The local is copied into\nthe slot only if it is written while the slot is live, or at a flush.\n\nBounds checks are remembered per address slot within a block, keyed\nby the local an alias reads: a later access ending no further skips\nits check. Memory only grows, so a passed check holds until the slot\nchanges or the block ends.\n\narm64: seqhash 2819 -> 2011 ms, sieve 314 -> 237, matrix 141 -> 111,\nheapsort 865 -> 784, ctype 219 -> 188, base64 78 -> 66.",
          "timestamp": "2026-12-28T20:24:00+01:00",
          "tree_id": "6fb8e47583b6c72331b44d746a6a79000f4b0896",
          "url": "https://github.com/evacchi/bloody-wasm/commit/ae020615d769dcabdabd6bf9487d0792130960ec"
        },
        "date": 1798485986006,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 249.423,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 248.0, 249.4, 249.5"
          },
          {
            "name": "shootout-ctype",
            "value": 494.589,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 492.6, 494.6, 495.3"
          },
          {
            "name": "shootout-ed25519",
            "value": 6276.209,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6245.3, 6276.2, 6309.3"
          },
          {
            "name": "shootout-fib2",
            "value": 1488.989,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1472.3, 1489.0, 1489.7"
          },
          {
            "name": "shootout-gimli",
            "value": 3.496,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.5, 3.6"
          },
          {
            "name": "shootout-heapsort",
            "value": 1558.91,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1557.8, 1558.9, 1568.3"
          },
          {
            "name": "shootout-keccak",
            "value": 17.544,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17.5, 17.5, 17.6"
          },
          {
            "name": "shootout-matrix",
            "value": 317.342,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 317.3, 317.3, 317.4"
          },
          {
            "name": "shootout-memmove",
            "value": 14.525,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 14.5, 14.5, 14.8"
          },
          {
            "name": "shootout-minicsv",
            "value": 826.986,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 823.1, 827.0, 828.2"
          },
          {
            "name": "shootout-random",
            "value": 256.551,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 256.3, 256.6, 256.9"
          },
          {
            "name": "shootout-seqhash",
            "value": 5537.434,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5505.4, 5537.4, 5541.1"
          },
          {
            "name": "shootout-sieve",
            "value": 508.93,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 503.7, 508.9, 513.7"
          },
          {
            "name": "shootout-switch",
            "value": 70.889,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 70.7, 70.9, 71.0"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.952,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.9, 2.0, 2.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.681,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.6, 2.7, 2.7"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "36e65c1dec7c25576e9edaf3e167c1ebf38785b0",
          "message": "Run memory.copy and memory.fill natively\n\nBoth exited to the interpreter for every call; ed25519's memset alone\nmade 30,000 exits per run.\n\nBoth ranges are bounds-checked first, so a trap writes nothing; then\nthe bytes move in stages. arm64 moves 128-byte chunks through v0..v7,\nloading a whole chunk before storing it so an overlapping copy never\nloads bytes it has just stored, then 32, 8 and 1 bytes. x86-64 moves\n16 bytes through xmm0, then single bytes: rep movsb would take the\nrsi/rdi cache registers and is slow backward and under Rosetta.\nA copy with the destination above the source runs from the end.\n\nA memory.copy loop like shootout-memmove's now runs within 10% of\nwazero; arm64 memmove 13.3 -> 11.6 ms, minicsv 374 -> 348.",
          "timestamp": "2026-12-28T20:40:41+01:00",
          "tree_id": "2eb46243fbfdfe02c991a13e811b4326007d87a5",
          "url": "https://github.com/evacchi/bloody-wasm/commit/36e65c1dec7c25576e9edaf3e167c1ebf38785b0"
        },
        "date": 1798487845654,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 221.973,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 221.0, 222.0, 223.4"
          },
          {
            "name": "shootout-ctype",
            "value": 524.714,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 524.0, 524.7, 531.2"
          },
          {
            "name": "shootout-ed25519",
            "value": 10844.571,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10820.8, 10844.6, 10859.2"
          },
          {
            "name": "shootout-fib2",
            "value": 1683.293,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1681.8, 1683.3, 1684.2"
          },
          {
            "name": "shootout-gimli",
            "value": 3.182,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.2, 3.2, 3.2"
          },
          {
            "name": "shootout-heapsort",
            "value": 1456.604,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1454.3, 1456.6, 1456.9"
          },
          {
            "name": "shootout-keccak",
            "value": 13.186,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13.2, 13.2, 13.4"
          },
          {
            "name": "shootout-matrix",
            "value": 335.855,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 334.1, 335.9, 341.7"
          },
          {
            "name": "shootout-memmove",
            "value": 44.08,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 44.1, 44.1, 44.8"
          },
          {
            "name": "shootout-minicsv",
            "value": 938.176,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 937.3, 938.2, 938.2"
          },
          {
            "name": "shootout-random",
            "value": 184.828,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.7, 184.8, 185.0"
          },
          {
            "name": "shootout-seqhash",
            "value": 6140.956,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6137.9, 6141.0, 6150.1"
          },
          {
            "name": "shootout-sieve",
            "value": 470.718,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 467.5, 470.7, 482.4"
          },
          {
            "name": "shootout-switch",
            "value": 59.319,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 59.3, 59.3, 60.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.965,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.9, 2.0, 2.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 3.084,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 3.1, 3.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "5b89785503356d6e8c56cce0d577311b0a57e046",
          "message": "Drop references to a private benchmark repo",
          "timestamp": "2026-12-28T20:59:13+01:00",
          "tree_id": "d1fb4473cc3a2369cb8d1f167d8f4c29c5d45df1",
          "url": "https://github.com/evacchi/bloody-wasm/commit/5b89785503356d6e8c56cce0d577311b0a57e046"
        },
        "date": 1798488109357,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 112.727,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 111.9, 112.7, 115.7"
          },
          {
            "name": "shootout-ctype",
            "value": 336.299,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 320.7, 336.3, 340.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 3753.451,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3740.2, 3753.5, 3760.5"
          },
          {
            "name": "shootout-fib2",
            "value": 918.811,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 908.6, 918.8, 938.0"
          },
          {
            "name": "shootout-gimli",
            "value": 1.383,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 1041.087,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1024.0, 1041.1, 1066.3"
          },
          {
            "name": "shootout-keccak",
            "value": 9.576,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9.5, 9.6, 9.6"
          },
          {
            "name": "shootout-matrix",
            "value": 155.69,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 152.2, 155.7, 155.8"
          },
          {
            "name": "shootout-memmove",
            "value": 21.509,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 21.4, 21.5, 21.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 395.759,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 394.5, 395.8, 397.6"
          },
          {
            "name": "shootout-random",
            "value": 135.168,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 133.4, 135.2, 135.9"
          },
          {
            "name": "shootout-seqhash",
            "value": 2849.498,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2843.4, 2849.5, 2917.6"
          },
          {
            "name": "shootout-sieve",
            "value": 268.512,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 267.4, 268.5, 273.1"
          },
          {
            "name": "shootout-switch",
            "value": 43.473,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 43.4, 43.5, 43.6"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.88,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 0.9, 0.9, 0.9"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.316,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.3, 1.3, 1.3"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "602ab267788f7f7515edc869891a486549dae5da",
          "message": "Rename registers on local.set and drop dead values\n\nlocal.set and local.tee copied the stack slot's register into the\nlocal's: one value held two registers, and the copy forced evictions.\nThe register now becomes the local's, and the stack slot an alias of\nit when a tee keeps it live.\n\nThe dry run records writes and flushes besides reads, so a value\nwritten again before any read or flush is dead: eviction drops it\nwithout a store. Reads through an alias also record the stack slot,\nor a tee's slot read later would look dead; a test covers that.\n\nThe dry run's read cursors are now rewound for the real run; they were\nleft at the end, so next-use eviction saw no reads.\n\nkeccak 3.4 -> 2.5 ms (wazero 2.0), seqhash 1940 -> 1840 ms.",
          "timestamp": "2026-12-28T21:36:14+01:00",
          "tree_id": "59dec2a9ab8a784ca68bd0c60015d0b6cde9db05",
          "url": "https://github.com/evacchi/bloody-wasm/commit/602ab267788f7f7515edc869891a486549dae5da"
        },
        "date": 1798490309720,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 222.959,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 221.4, 223.0, 223.8"
          },
          {
            "name": "shootout-ctype",
            "value": 524.232,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 524.2, 524.2, 525.6"
          },
          {
            "name": "shootout-ed25519",
            "value": 10806.487,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10773.7, 10806.5, 10843.8"
          },
          {
            "name": "shootout-fib2",
            "value": 1682.13,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1681.1, 1682.1, 1704.8"
          },
          {
            "name": "shootout-gimli",
            "value": 3.173,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.2, 3.2, 3.2"
          },
          {
            "name": "shootout-heapsort",
            "value": 1461.061,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1459.6, 1461.1, 1461.7"
          },
          {
            "name": "shootout-keccak",
            "value": 13.209,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13.1, 13.2, 14.7"
          },
          {
            "name": "shootout-matrix",
            "value": 335.395,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 334.2, 335.4, 335.6"
          },
          {
            "name": "shootout-memmove",
            "value": 22.819,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.7, 22.8, 22.9"
          },
          {
            "name": "shootout-minicsv",
            "value": 953.376,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 952.2, 953.4, 953.6"
          },
          {
            "name": "shootout-random",
            "value": 184.782,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.7, 184.8, 185.0"
          },
          {
            "name": "shootout-seqhash",
            "value": 6159.467,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6154.7, 6159.5, 6162.7"
          },
          {
            "name": "shootout-sieve",
            "value": 472.67,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 472.1, 472.7, 476.6"
          },
          {
            "name": "shootout-switch",
            "value": 59.035,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 59.0, 59.0, 59.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.89,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.9, 1.9, 1.9"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.972,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.0, 3.0, 3.0"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "2af7af0a0d3611cf407e9734976cc73a5fb10b77",
          "message": "Skip storing values dead after a flush\n\nA flush stored every dirty value. The dry run now solves liveness over\nthe function's blocks, backward to a fixpoint: a branch keeps what its\ntargets read, a return its results, any other flush (a call, an exit\nto the interpreter) everything. A flush stores only what stays live;\neviction drops a value the next flush would not keep.\n\nTwo orderings matter within an op: aliases are copied before the flush\nis recorded, as they read before it; a write counts after the op's\nflushes, as an exit's result is written after it. Functions whose bit\nsets would pass a budget skip liveness and store as before.\n\nfib2 790 -> 740 ms, gimli 1.26 -> 1.18 ms. Compiling the 2182 Go\nbinary: 3.3 -> 4.1 s.",
          "timestamp": "2026-12-28T22:19:14+01:00",
          "tree_id": "a882a2ffbc54efa0c74b06af4a278c35a4ea10ca",
          "url": "https://github.com/evacchi/bloody-wasm/commit/2af7af0a0d3611cf407e9734976cc73a5fb10b77"
        },
        "date": 1798492947952,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 206.962,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 206.5, 207.0, 214.2"
          },
          {
            "name": "shootout-ctype",
            "value": 508.503,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 508.5, 508.5, 509.0"
          },
          {
            "name": "shootout-ed25519",
            "value": 9724.063,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9718.8, 9724.1, 9745.6"
          },
          {
            "name": "shootout-fib2",
            "value": 1704.723,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1704.6, 1704.7, 1742.3"
          },
          {
            "name": "shootout-gimli",
            "value": 2.781,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 2.8, 2.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1425.063,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1424.5, 1425.1, 1427.1"
          },
          {
            "name": "shootout-keccak",
            "value": 10.906,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10.9, 10.9, 10.9"
          },
          {
            "name": "shootout-matrix",
            "value": 305.473,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 304.5, 305.5, 306.3"
          },
          {
            "name": "shootout-memmove",
            "value": 22.815,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.8, 22.8, 22.8"
          },
          {
            "name": "shootout-minicsv",
            "value": 924.805,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 923.9, 924.8, 942.1"
          },
          {
            "name": "shootout-random",
            "value": 184.944,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.9, 184.9, 185.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 5189.035,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5187.5, 5189.0, 5202.4"
          },
          {
            "name": "shootout-sieve",
            "value": 464.141,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 463.9, 464.1, 466.8"
          },
          {
            "name": "shootout-switch",
            "value": 58.141,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 58.0, 58.1, 58.2"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.632,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.464,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.5, 2.5, 2.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "298e63115b10fd052f8f2f014db8f35ac3eb98ba",
          "message": "Revert \"Skip storing values dead after a flush\"\n\nThis reverts commit 2af7af0. Liveness cost about 0.8 s of compile time\non the 2182 Go binary (3.3 -> 4.1 s) for 5% on fib2 and gimli only.\nKept in history for when the solver is cheaper.",
          "timestamp": "2026-12-28T22:20:51+01:00",
          "tree_id": "0127c15bcc27146064aa81dda456124feae4b9da",
          "url": "https://github.com/evacchi/bloody-wasm/commit/298e63115b10fd052f8f2f014db8f35ac3eb98ba"
        },
        "date": 1798493145863,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 207.176,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 206.3, 207.2, 207.7"
          },
          {
            "name": "shootout-ctype",
            "value": 525.689,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 525.4, 525.7, 526.5"
          },
          {
            "name": "shootout-ed25519",
            "value": 9850.512,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9830.0, 9850.5, 9860.5"
          },
          {
            "name": "shootout-fib2",
            "value": 1679.272,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1678.4, 1679.3, 1679.4"
          },
          {
            "name": "shootout-gimli",
            "value": 2.784,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 2.8, 2.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1426.592,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1424.8, 1426.6, 1427.2"
          },
          {
            "name": "shootout-keccak",
            "value": 10.954,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10.9, 11.0, 11.1"
          },
          {
            "name": "shootout-matrix",
            "value": 304.835,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 304.5, 304.8, 311.1"
          },
          {
            "name": "shootout-memmove",
            "value": 23.446,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 23.4, 23.4, 23.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 933.034,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 932.4, 933.0, 935.5"
          },
          {
            "name": "shootout-random",
            "value": 184.916,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.8, 184.9, 184.9"
          },
          {
            "name": "shootout-seqhash",
            "value": 5209.376,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5196.8, 5209.4, 5210.7"
          },
          {
            "name": "shootout-sieve",
            "value": 464.719,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 462.9, 464.7, 467.9"
          },
          {
            "name": "shootout-switch",
            "value": 58.075,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 58.0, 58.1, 58.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.634,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.7"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.462,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.5, 2.5, 2.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "048c10897b7dee1f331fd4527dcafabbb79e9c1b",
          "message": "Call with bl and ret; skip a dying frame's stores\n\nNative calls branched with b and returned through the shadow stack with\nbr: the CPU predicted neither return. They now call with bl or blr and\nreturn with ret, which its return stack predicts; the shadow stack\nstill holds the return address, so exits resume as before.\n\nA return stored every dirty value, but the frame dies there, but for\nits results: values from the results up are now dropped (both\nbackends).\n\ned25519, whose hot spot is a small 128-bit multiply helper,\n2.40 -> 2.20 s; fib2 788 -> 742 ms.",
          "timestamp": "2026-12-28T22:35:25+01:00",
          "tree_id": "138ae1a1ec8d39fa89fa9443794d0276d7069344",
          "url": "https://github.com/evacchi/bloody-wasm/commit/048c10897b7dee1f331fd4527dcafabbb79e9c1b"
        },
        "date": 1798493815442,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 109.953,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 109.8, 110.0, 110.2"
          },
          {
            "name": "shootout-ctype",
            "value": 321.53,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 318.8, 321.5, 321.7"
          },
          {
            "name": "shootout-ed25519",
            "value": 3180.415,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3169.7, 3180.4, 3195.8"
          },
          {
            "name": "shootout-fib2",
            "value": 768.46,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 768.0, 768.5, 796.2"
          },
          {
            "name": "shootout-gimli",
            "value": 1.425,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 1045.749,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1045.3, 1045.7, 1046.5"
          },
          {
            "name": "shootout-keccak",
            "value": 7.785,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7.8, 7.8, 7.8"
          },
          {
            "name": "shootout-matrix",
            "value": 124.207,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 123.4, 124.2, 125.1"
          },
          {
            "name": "shootout-memmove",
            "value": 13.369,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13.4, 13.4, 13.5"
          },
          {
            "name": "shootout-minicsv",
            "value": 388.427,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 385.8, 388.4, 394.7"
          },
          {
            "name": "shootout-random",
            "value": 132.669,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 132.5, 132.7, 132.7"
          },
          {
            "name": "shootout-seqhash",
            "value": 2360.196,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2347.8, 2360.2, 2385.9"
          },
          {
            "name": "shootout-sieve",
            "value": 257.488,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 257.5, 257.5, 258.3"
          },
          {
            "name": "shootout-switch",
            "value": 43.932,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 43.6, 43.9, 44.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.792,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 0.8, 0.8, 0.8"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.232,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.3"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "ee3c18362ddc6cdc4b059223cc2a2ace62d4c502",
          "message": "Add a Sightglass A/B comparison to bench\n\nShootout kernels hid regressions in real programs (bl/ret: hashset\n+40%). bench/sightglass.sh fetches 91 Sightglass modules, with their\ninputs, at a pinned commit; bench/compare.sh times two wasmbench builds\nover them, alternating runs, and reports per-program ratios and their\ngeometric mean, leaving out programs too noisy to judge.",
          "timestamp": "2026-12-29T09:53:32+01:00",
          "tree_id": "73de161e1d629ad7d905a587c3f06a0064084c61",
          "url": "https://github.com/evacchi/bloody-wasm/commit/ee3c18362ddc6cdc4b059223cc2a2ace62d4c502"
        },
        "date": 1798534750261,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 206.46,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 206.4, 206.5, 206.6"
          },
          {
            "name": "shootout-ctype",
            "value": 573.553,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 573.5, 573.6, 574.0"
          },
          {
            "name": "shootout-ed25519",
            "value": 9291.48,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9272.1, 9291.5, 9316.3"
          },
          {
            "name": "shootout-fib2",
            "value": 1701.764,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1700.3, 1701.8, 1704.4"
          },
          {
            "name": "shootout-gimli",
            "value": 2.767,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 2.8, 2.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1429.771,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1427.9, 1429.8, 1444.9"
          },
          {
            "name": "shootout-keccak",
            "value": 10.914,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10.9, 10.9, 10.9"
          },
          {
            "name": "shootout-matrix",
            "value": 305.186,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 304.1, 305.2, 305.6"
          },
          {
            "name": "shootout-memmove",
            "value": 22.683,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.6, 22.7, 22.7"
          },
          {
            "name": "shootout-minicsv",
            "value": 904.815,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 903.1, 904.8, 907.1"
          },
          {
            "name": "shootout-random",
            "value": 184.866,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.8, 184.9, 185.0"
          },
          {
            "name": "shootout-seqhash",
            "value": 5071.894,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5069.4, 5071.9, 5089.7"
          },
          {
            "name": "shootout-sieve",
            "value": 466.312,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 465.1, 466.3, 467.4"
          },
          {
            "name": "shootout-switch",
            "value": 58.102,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 58.1, 58.1, 58.2"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.636,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.7"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.459,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.5, 2.5, 2.5"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "73936813cc3ba630af409079afdca4bb6643d998",
          "message": "Run the Go, TinyGo and Zig stdlib tests nightly\n\nThese suites found bugs the spec tests missed (gimli's miscompile,\nWASI path handling) but ran only from scratch scripts. tests/stdlibs\nbuilds the test binaries as wazero's stdlibs suite does and runs them\nunder bloodywasm, failing on any result not in known-failures.txt\n(five TinyGo allocation-count tests). Nightly, not per push: the\nbuild needs three toolchains.",
          "timestamp": "2026-12-29T10:08:28+01:00",
          "tree_id": "3ebd0601fd68fb7e7f6d825a5e8ad51e4948e7c5",
          "url": "https://github.com/evacchi/bloody-wasm/commit/73936813cc3ba630af409079afdca4bb6643d998"
        },
        "date": 1798535446634,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 115.561,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 114.3, 115.6, 117.0"
          },
          {
            "name": "shootout-ctype",
            "value": 331.037,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 318.7, 331.0, 338.7"
          },
          {
            "name": "shootout-ed25519",
            "value": 3268.216,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3238.6, 3268.2, 3346.7"
          },
          {
            "name": "shootout-fib2",
            "value": 777.086,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 762.8, 777.1, 786.0"
          },
          {
            "name": "shootout-gimli",
            "value": 1.42,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 1053.05,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1051.8, 1053.1, 1073.5"
          },
          {
            "name": "shootout-keccak",
            "value": 8.209,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 8.2, 8.2, 8.2"
          },
          {
            "name": "shootout-matrix",
            "value": 132.709,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 130.1, 132.7, 138.8"
          },
          {
            "name": "shootout-memmove",
            "value": 13.937,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13.8, 13.9, 13.9"
          },
          {
            "name": "shootout-minicsv",
            "value": 402.676,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 393.0, 402.7, 403.1"
          },
          {
            "name": "shootout-random",
            "value": 139.228,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 139.0, 139.2, 139.5"
          },
          {
            "name": "shootout-seqhash",
            "value": 2411.318,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2405.8, 2411.3, 2456.5"
          },
          {
            "name": "shootout-sieve",
            "value": 259.402,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 256.4, 259.4, 276.4"
          },
          {
            "name": "shootout-switch",
            "value": 44.933,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 44.9, 44.9, 45.0"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.787,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 0.8, 0.8, 0.8"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.208,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.2"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "fa846ed9b663f3bf099e7e3dd0f4aab43cf1ef8a",
          "message": "Compile test cases reproducibly\n\nwast2json records the script's path, a fresh temp directory on every\nbuild, so each rebuild rewrote every json file. Running it from that\ndirectory records the bare name instead.",
          "timestamp": "2026-12-29T19:25:13+01:00",
          "tree_id": "b5cb43d65dd35229ddb5926fc6781bbaa9adf0f8",
          "url": "https://github.com/evacchi/bloody-wasm/commit/fa846ed9b663f3bf099e7e3dd0f4aab43cf1ef8a"
        },
        "date": 1798568853586,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 206.719,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 206.0, 206.7, 208.4"
          },
          {
            "name": "shootout-ctype",
            "value": 503.349,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 503.3, 503.3, 504.1"
          },
          {
            "name": "shootout-ed25519",
            "value": 9227.471,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9215.4, 9227.5, 9239.0"
          },
          {
            "name": "shootout-fib2",
            "value": 1678.91,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1678.1, 1678.9, 1680.2"
          },
          {
            "name": "shootout-gimli",
            "value": 2.798,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 2.8, 2.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1419.457,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1417.9, 1419.5, 1427.6"
          },
          {
            "name": "shootout-keccak",
            "value": 10.93,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 10.9, 10.9, 11.0"
          },
          {
            "name": "shootout-matrix",
            "value": 304.642,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 304.5, 304.6, 304.8"
          },
          {
            "name": "shootout-memmove",
            "value": 22.981,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.7, 23.0, 23.0"
          },
          {
            "name": "shootout-minicsv",
            "value": 794.866,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 794.6, 794.9, 795.2"
          },
          {
            "name": "shootout-random",
            "value": 184.876,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 184.8, 184.9, 185.0"
          },
          {
            "name": "shootout-seqhash",
            "value": 5095.592,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5089.8, 5095.6, 5100.2"
          },
          {
            "name": "shootout-sieve",
            "value": 465.22,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 464.2, 465.2, 465.3"
          },
          {
            "name": "shootout-switch",
            "value": 59.756,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 59.6, 59.8, 59.8"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.634,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-xchacha20",
            "value": 2.506,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.5, 2.5, 2.5"
          }
        ]
      }
    ],
    "bloodywasm interpreter (arm64)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "fb97998bb3b7a0b83c934fd321762e9f3cb6f148",
          "message": "Make native code resumable\n\nNative code now keeps its return addresses in a shadow stack Blood\nowns, and its state in a context. It can therefore exit at any point\nand be resumed, as wazero's compiler does.\n\nThat lifts the whole-function limit: every function compiles. An op\nthe backend lacks exits for one interpreter step; host calls,\ncall_indirect and calls across instances exit for Blood to perform\nthe call, or to hand back a native entry to call directly.\n\nShootout benchmarks run 1.3x (random, float-bound) to 7.6x (matrix)\nfaster than the interpreter.",
          "timestamp": "2026-12-28T17:20:18+01:00",
          "tree_id": "56a880e1fea5244b7f7684ac5668c9d25406662b",
          "url": "https://github.com/evacchi/bloody-wasm/commit/fb97998bb3b7a0b83c934fd321762e9f3cb6f148"
        },
        "date": 1798477330381,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 2521.595,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2521.5, 2521.6, 2521.9"
          },
          {
            "name": "shootout-ctype",
            "value": 3764.368,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3763.9, 3764.4, 3764.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 39018.156,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 39016.1, 39018.2, 39018.9"
          },
          {
            "name": "shootout-fib2",
            "value": 4420.811,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4417.6, 4420.8, 4422.6"
          },
          {
            "name": "shootout-gimli",
            "value": 30.87,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 30.5, 30.9, 31.0"
          },
          {
            "name": "shootout-heapsort",
            "value": 8246.52,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 8240.8, 8246.5, 8248.7"
          },
          {
            "name": "shootout-keccak",
            "value": 82.317,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 82.3, 82.3, 82.4"
          },
          {
            "name": "shootout-matrix",
            "value": 1593.4,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1592.2, 1593.4, 1594.2"
          },
          {
            "name": "shootout-memmove",
            "value": 20.827,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 20.8, 20.8, 20.8"
          },
          {
            "name": "shootout-minicsv",
            "value": 4700.695,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4700.2, 4700.7, 4701.0"
          },
          {
            "name": "shootout-random",
            "value": 347.572,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 347.6, 347.6, 347.6"
          },
          {
            "name": "shootout-seqhash",
            "value": 50080.652,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 50005.1, 50080.7, 50093.9"
          },
          {
            "name": "shootout-sieve",
            "value": 3763.575,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3760.4, 3763.6, 3764.2"
          },
          {
            "name": "shootout-switch",
            "value": 106.174,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 106.1, 106.2, 106.2"
          },
          {
            "name": "shootout-xblabla20",
            "value": 15.424,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 15.4, 15.4, 15.4"
          },
          {
            "name": "shootout-xchacha20",
            "value": 25.746,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 25.7, 25.7, 25.8"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "e7cd80b15a27d08feb17ded8b2e8ca314b51bb92",
          "message": "Track constants and drop popped temporaries\n\nConst ops now record a slot's value instead of emitting code. Adds,\nsubtracts, compares and shifts by a small constant use immediate\nforms, and a branch on a known condition folds to a jump or to\nnothing. Wider constants are built once into a cache register.\n\nConstant tracking alone made switch 20% slower: operand-stack\ntemporaries, dead once popped, were still written back at every\nbranch, now with a movz each. A slot above the locals is dead once an\nop pops it, so the cache forgets it instead. Copies and a select's\ncondition, which v128 select reads twice, only peek.\n\nA differential test checks the folded forms against the\ninterpreter's numerics. Benchmarks are up to 23% faster; none is\nslower.",
          "timestamp": "2026-12-28T17:49:09+01:00",
          "tree_id": "1be81e348ffa0128d1350e327ca2c321f02abfb2",
          "url": "https://github.com/evacchi/bloody-wasm/commit/e7cd80b15a27d08feb17ded8b2e8ca314b51bb92"
        },
        "date": 1798480747960,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 568.053,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 567.9, 568.1, 568.1"
          },
          {
            "name": "shootout-ctype",
            "value": 887.866,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 887.8, 887.9, 888.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 9455.369,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9454.3, 9455.4, 9457.0"
          },
          {
            "name": "shootout-fib2",
            "value": 1922.518,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1922.1, 1922.5, 1923.3"
          },
          {
            "name": "shootout-gimli",
            "value": 5.724,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.7, 5.7, 5.7"
          },
          {
            "name": "shootout-heapsort",
            "value": 1961.244,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1960.3, 1961.2, 1962.6"
          },
          {
            "name": "shootout-keccak",
            "value": 26.884,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 26.9, 26.9, 26.9"
          },
          {
            "name": "shootout-matrix",
            "value": 544.063,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 544.0, 544.1, 544.3"
          },
          {
            "name": "shootout-memmove",
            "value": 15.014,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 15.0, 15.0, 15.0"
          },
          {
            "name": "shootout-minicsv",
            "value": 1353.807,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1353.1, 1353.8, 1353.9"
          },
          {
            "name": "shootout-random",
            "value": 234.204,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 234.0, 234.2, 234.2"
          },
          {
            "name": "shootout-seqhash",
            "value": 13142.272,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13137.6, 13142.3, 13144.8"
          },
          {
            "name": "shootout-sieve",
            "value": 1736.976,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1733.0, 1737.0, 1742.1"
          },
          {
            "name": "shootout-switch",
            "value": 77.917,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 77.4, 77.9, 78.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 4.001,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4.0, 4.0, 4.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 6.286,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6.3, 6.3, 6.3"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "2d2f2711a68affebeb77896edf7cac06c0594121",
          "message": "Fix POSIX path cases found by Go's os tests\n\n- #cons gains null: reads end at once, writes are discarded. Go\n  opens /dev/null, and /dev is #cons.\n- A trailing slash follows a link in the last component: \"link/\"\n  names a directory.\n- O_CREAT|O_EXCL never follows a link, so a dangling one is EEXIST\n  rather than created through.\n- Removing \".\" is EINVAL and \"..\" ENOTEMPTY, instead of removing\n  the directory under another name.\n\nGo's wasip1 os tests now pass, as do the other 59 packages wazero\nbenchmarks.",
          "timestamp": "2026-12-28T18:52:37+01:00",
          "tree_id": "82170b00659e76404281286fe27701fea0a8491c",
          "url": "https://github.com/evacchi/bloody-wasm/commit/2d2f2711a68affebeb77896edf7cac06c0594121"
        },
        "date": 1798482305011,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 321.883,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 321.8, 321.9, 321.9"
          },
          {
            "name": "shootout-ctype",
            "value": 682.86,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 682.6, 682.9, 683.2"
          },
          {
            "name": "shootout-ed25519",
            "value": 7608.105,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7605.1, 7608.1, 7612.1"
          },
          {
            "name": "shootout-fib2",
            "value": 1769.59,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1769.2, 1769.6, 1769.6"
          },
          {
            "name": "shootout-gimli",
            "value": 5.34,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-heapsort",
            "value": 1537.034,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1537.0, 1537.0, 1537.5"
          },
          {
            "name": "shootout-keccak",
            "value": 17.377,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17.4, 17.4, 17.4"
          },
          {
            "name": "shootout-matrix",
            "value": 413.084,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 413.0, 413.1, 413.1"
          },
          {
            "name": "shootout-memmove",
            "value": 19.641,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 19.6, 19.6, 19.7"
          },
          {
            "name": "shootout-minicsv",
            "value": 1241.979,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1239.8, 1242.0, 1242.6"
          },
          {
            "name": "shootout-random",
            "value": 161.713,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 161.6, 161.7, 161.8"
          },
          {
            "name": "shootout-seqhash",
            "value": 8884.525,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 8884.0, 8884.5, 8885.7"
          },
          {
            "name": "shootout-sieve",
            "value": 1481.947,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1481.7, 1481.9, 1482.6"
          },
          {
            "name": "shootout-switch",
            "value": 69.392,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 69.4, 69.4, 69.4"
          },
          {
            "name": "shootout-xblabla20",
            "value": 2.861,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.9, 2.9, 2.9"
          },
          {
            "name": "shootout-xchacha20",
            "value": 4.059,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4.1, 4.1, 4.1"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "efba0c4e161bae431e744e3301403c4ecabfdb83",
          "message": "Add an x86-64 JIT backend\n\nThe same design as arm64: per-op templates over frame slots, the\nregister cache with constants, a shadow stack for return addresses,\nand resumable exits for ops it lacks, host and indirect calls.\namd64.blood reuses arm64.blood's shared types; its encoder and cache\nare its own.\n\nNative code never touches the hardware stack, so bw_jit_enter calls\nit and an exit is a ret. Only the frame, memory base, shadow stack and\ncontext are pinned (rbx, r12, r14, r15); memory length, globals, the\nslot limit and the call depth are read from the context. Calls are\nrel32, so every function compiles. Scalar f32/f64 min and max exit to\nthe interpreter: minss/maxss differ from Wasm on NaN and zeros.\n\nRt.arch picks the backend at run time. CI now runs on x86-64 too.\n\nUnder Rosetta, the spec suite, Zig's std tests and the 60 Go wasip1\npackages pass.",
          "timestamp": "2026-12-28T19:08:46+01:00",
          "tree_id": "4ff55dab591df0008389800595b6785cec518f90",
          "url": "https://github.com/evacchi/bloody-wasm/commit/efba0c4e161bae431e744e3301403c4ecabfdb83"
        },
        "date": 1798482596556,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 321.717,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 321.6, 321.7, 321.8"
          },
          {
            "name": "shootout-ctype",
            "value": 681.818,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 681.7, 681.8, 682.0"
          },
          {
            "name": "shootout-ed25519",
            "value": 7554.265,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7552.3, 7554.3, 7556.6"
          },
          {
            "name": "shootout-fib2",
            "value": 1768.564,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1768.6, 1768.6, 1768.6"
          },
          {
            "name": "shootout-gimli",
            "value": 5.331,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 1536.194,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1535.6, 1536.2, 1536.3"
          },
          {
            "name": "shootout-keccak",
            "value": 17.373,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17.3, 17.4, 17.5"
          },
          {
            "name": "shootout-matrix",
            "value": 412.736,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 412.7, 412.7, 412.9"
          },
          {
            "name": "shootout-memmove",
            "value": 19.396,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 19.4, 19.4, 19.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 1239.252,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1235.7, 1239.3, 1239.8"
          },
          {
            "name": "shootout-random",
            "value": 161.51,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 161.5, 161.5, 161.5"
          },
          {
            "name": "shootout-seqhash",
            "value": 9119.147,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9118.0, 9119.1, 9119.2"
          },
          {
            "name": "shootout-sieve",
            "value": 1477.055,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1476.9, 1477.1, 1477.5"
          },
          {
            "name": "shootout-switch",
            "value": 69.285,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 69.3, 69.3, 69.3"
          },
          {
            "name": "shootout-xblabla20",
            "value": 2.876,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.9, 2.9, 2.9"
          },
          {
            "name": "shootout-xchacha20",
            "value": 4.057,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4.1, 4.1, 4.1"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "0839493b6c0efbc99c71030d71d62f371fbd639b",
          "message": "Fold memory offsets into loads and stores\n\narm64 pins the memory end instead of its length: one add with uxtw\nforms base + address, and the offset rides in the access's immediate.\nx86-64 uses a [r12 + rax + disp32] operand. Both drop the separate\noffset add.",
          "timestamp": "2026-12-28T19:24:15+01:00",
          "tree_id": "f0892bf4e23c663aed556432d3d4420f4b947f7a",
          "url": "https://github.com/evacchi/bloody-wasm/commit/0839493b6c0efbc99c71030d71d62f371fbd639b"
        },
        "date": 1798482850240,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 328.177,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 328.1, 328.2, 328.6"
          },
          {
            "name": "shootout-ctype",
            "value": 688.6,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 688.4, 688.6, 688.6"
          },
          {
            "name": "shootout-ed25519",
            "value": 7385.571,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7384.9, 7385.6, 7385.9"
          },
          {
            "name": "shootout-fib2",
            "value": 1770.006,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1769.5, 1770.0, 1770.5"
          },
          {
            "name": "shootout-gimli",
            "value": 5.289,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-heapsort",
            "value": 1607.957,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1607.9, 1608.0, 1608.5"
          },
          {
            "name": "shootout-keccak",
            "value": 17.691,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 17.7, 17.7, 17.7"
          },
          {
            "name": "shootout-matrix",
            "value": 395.585,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 395.4, 395.6, 395.6"
          },
          {
            "name": "shootout-memmove",
            "value": 19.416,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 19.4, 19.4, 19.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 1254.499,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1253.9, 1254.5, 1256.3"
          },
          {
            "name": "shootout-random",
            "value": 161.542,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 161.5, 161.5, 161.6"
          },
          {
            "name": "shootout-seqhash",
            "value": 9054.894,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9053.9, 9054.9, 9055.1"
          },
          {
            "name": "shootout-sieve",
            "value": 1678.861,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1678.5, 1678.9, 1679.4"
          },
          {
            "name": "shootout-switch",
            "value": 70.827,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 70.8, 70.8, 70.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 2.805,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.8, 2.8, 2.8"
          },
          {
            "name": "shootout-xchacha20",
            "value": 3.882,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.9, 3.9, 3.9"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "ae020615d769dcabdabd6bf9487d0792130960ec",
          "message": "Defer local.get copies and reuse bounds checks\n\nlocal.get copied each local into a fresh operand-stack slot, so every\nuse paid a mov, and a load's address was a new slot each time: no\nbounds check could be reused.\n\nA local.get into a stack slot now records an alias: reads of the slot\nread the local's register, and emit nothing. The local is copied into\nthe slot only if it is written while the slot is live, or at a flush.\n\nBounds checks are remembered per address slot within a block, keyed\nby the local an alias reads: a later access ending no further skips\nits check. Memory only grows, so a passed check holds until the slot\nchanges or the block ends.\n\narm64: seqhash 2819 -> 2011 ms, sieve 314 -> 237, matrix 141 -> 111,\nheapsort 865 -> 784, ctype 219 -> 188, base64 78 -> 66.",
          "timestamp": "2026-12-28T20:24:00+01:00",
          "tree_id": "6fb8e47583b6c72331b44d746a6a79000f4b0896",
          "url": "https://github.com/evacchi/bloody-wasm/commit/ae020615d769dcabdabd6bf9487d0792130960ec"
        },
        "date": 1798486065207,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.624,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.6, 167.6, 168.5"
          },
          {
            "name": "shootout-ctype",
            "value": 448.093,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 448.0, 448.1, 448.2"
          },
          {
            "name": "shootout-ed25519",
            "value": 4305.559,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 4304.7, 4305.6, 4305.6"
          },
          {
            "name": "shootout-fib2",
            "value": 1423.586,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1423.2, 1423.6, 1424.2"
          },
          {
            "name": "shootout-gimli",
            "value": 2.355,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.4, 2.4, 2.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 972.357,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 972.2, 972.4, 972.4"
          },
          {
            "name": "shootout-keccak",
            "value": 7.801,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7.8, 7.8, 7.8"
          },
          {
            "name": "shootout-matrix",
            "value": 247.874,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 247.8, 247.9, 248.2"
          },
          {
            "name": "shootout-memmove",
            "value": 20.182,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 20.1, 20.2, 20.2"
          },
          {
            "name": "shootout-minicsv",
            "value": 821.165,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 821.0, 821.2, 821.9"
          },
          {
            "name": "shootout-random",
            "value": 141.027,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.0, 141.0, 141.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 3642.252,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3642.2, 3642.3, 3643.5"
          },
          {
            "name": "shootout-sieve",
            "value": 544.925,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 544.6, 544.9, 545.1"
          },
          {
            "name": "shootout-switch",
            "value": 45.504,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.5, 45.5, 45.5"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.611,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.795,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.8, 1.8, 1.8"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "36e65c1dec7c25576e9edaf3e167c1ebf38785b0",
          "message": "Run memory.copy and memory.fill natively\n\nBoth exited to the interpreter for every call; ed25519's memset alone\nmade 30,000 exits per run.\n\nBoth ranges are bounds-checked first, so a trap writes nothing; then\nthe bytes move in stages. arm64 moves 128-byte chunks through v0..v7,\nloading a whole chunk before storing it so an overlapping copy never\nloads bytes it has just stored, then 32, 8 and 1 bytes. x86-64 moves\n16 bytes through xmm0, then single bytes: rep movsb would take the\nrsi/rdi cache registers and is slow backward and under Rosetta.\nA copy with the destination above the source runs from the end.\n\nA memory.copy loop like shootout-memmove's now runs within 10% of\nwazero; arm64 memmove 13.3 -> 11.6 ms, minicsv 374 -> 348.",
          "timestamp": "2026-12-28T20:40:41+01:00",
          "tree_id": "2eb46243fbfdfe02c991a13e811b4326007d87a5",
          "url": "https://github.com/evacchi/bloody-wasm/commit/36e65c1dec7c25576e9edaf3e167c1ebf38785b0"
        },
        "date": 1798487914010,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 135.041,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 134.8, 135.0, 135.1"
          },
          {
            "name": "shootout-ctype",
            "value": 340.703,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 340.6, 340.7, 340.9"
          },
          {
            "name": "shootout-ed25519",
            "value": 3137.363,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3137.3, 3137.4, 3140.7"
          },
          {
            "name": "shootout-fib2",
            "value": 1148.681,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1148.7, 1148.7, 1148.9"
          },
          {
            "name": "shootout-gimli",
            "value": 1.639,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-heapsort",
            "value": 912.935,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 912.5, 912.9, 914.5"
          },
          {
            "name": "shootout-keccak",
            "value": 5.813,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.8, 5.8, 5.8"
          },
          {
            "name": "shootout-matrix",
            "value": 167.788,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.6, 167.8, 167.9"
          },
          {
            "name": "shootout-memmove",
            "value": 16.488,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.5, 16.5, 16.5"
          },
          {
            "name": "shootout-minicsv",
            "value": 521.51,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 520.9, 521.5, 524.5"
          },
          {
            "name": "shootout-random",
            "value": 149.662,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.7, 149.7, 149.7"
          },
          {
            "name": "shootout-seqhash",
            "value": 3101.049,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3100.8, 3101.0, 3101.1"
          },
          {
            "name": "shootout-sieve",
            "value": 334.156,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 333.9, 334.2, 334.3"
          },
          {
            "name": "shootout-switch",
            "value": 43.653,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 43.6, 43.7, 43.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.2,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.606,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "5b89785503356d6e8c56cce0d577311b0a57e046",
          "message": "Drop references to a private benchmark repo",
          "timestamp": "2026-12-28T20:59:13+01:00",
          "tree_id": "d1fb4473cc3a2369cb8d1f167d8f4c29c5d45df1",
          "url": "https://github.com/evacchi/bloody-wasm/commit/5b89785503356d6e8c56cce0d577311b0a57e046"
        },
        "date": 1798488174834,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 135.203,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 135.2, 135.2, 135.2"
          },
          {
            "name": "shootout-ctype",
            "value": 339.412,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 339.3, 339.4, 339.5"
          },
          {
            "name": "shootout-ed25519",
            "value": 3140.387,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3137.8, 3140.4, 3146.7"
          },
          {
            "name": "shootout-fib2",
            "value": 1149.356,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1149.3, 1149.4, 1149.7"
          },
          {
            "name": "shootout-gimli",
            "value": 1.643,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-heapsort",
            "value": 914.047,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 913.2, 914.0, 915.0"
          },
          {
            "name": "shootout-keccak",
            "value": 5.81,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.8, 5.8, 5.8"
          },
          {
            "name": "shootout-matrix",
            "value": 168.047,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 168.0, 168.0, 168.1"
          },
          {
            "name": "shootout-memmove",
            "value": 16.587,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.5, 16.6, 16.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 526.943,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 521.3, 526.9, 534.6"
          },
          {
            "name": "shootout-random",
            "value": 149.669,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.7, 149.7, 149.7"
          },
          {
            "name": "shootout-seqhash",
            "value": 3101.659,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3101.3, 3101.7, 3101.7"
          },
          {
            "name": "shootout-sieve",
            "value": 332.142,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 331.5, 332.1, 333.4"
          },
          {
            "name": "shootout-switch",
            "value": 43.689,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 43.4, 43.7, 44.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.238,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.606,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "602ab267788f7f7515edc869891a486549dae5da",
          "message": "Rename registers on local.set and drop dead values\n\nlocal.set and local.tee copied the stack slot's register into the\nlocal's: one value held two registers, and the copy forced evictions.\nThe register now becomes the local's, and the stack slot an alias of\nit when a tee keeps it live.\n\nThe dry run records writes and flushes besides reads, so a value\nwritten again before any read or flush is dead: eviction drops it\nwithout a store. Reads through an alias also record the stack slot,\nor a tee's slot read later would look dead; a test covers that.\n\nThe dry run's read cursors are now rewound for the real run; they were\nleft at the end, so next-use eviction saw no reads.\n\nkeccak 3.4 -> 2.5 ms (wazero 2.0), seqhash 1940 -> 1840 ms.",
          "timestamp": "2026-12-28T21:36:14+01:00",
          "tree_id": "59dec2a9ab8a784ca68bd0c60015d0b6cde9db05",
          "url": "https://github.com/evacchi/bloody-wasm/commit/602ab267788f7f7515edc869891a486549dae5da"
        },
        "date": 1798490394152,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 127.32,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 127.3, 127.3, 127.4"
          },
          {
            "name": "shootout-ctype",
            "value": 341.121,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 341.0, 341.1, 341.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 3043.78,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3043.1, 3043.8, 3044.3"
          },
          {
            "name": "shootout-fib2",
            "value": 1107.081,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1106.8, 1107.1, 1107.2"
          },
          {
            "name": "shootout-gimli",
            "value": 1.739,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.7, 1.7, 1.7"
          },
          {
            "name": "shootout-heapsort",
            "value": 908.962,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 908.4, 909.0, 909.2"
          },
          {
            "name": "shootout-keccak",
            "value": 3.429,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.4"
          },
          {
            "name": "shootout-matrix",
            "value": 160.631,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 160.6, 160.6, 160.7"
          },
          {
            "name": "shootout-memmove",
            "value": 16.431,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.4, 16.4, 16.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 522.174,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 521.3, 522.2, 528.0"
          },
          {
            "name": "shootout-random",
            "value": 149.668,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.7, 149.7, 149.7"
          },
          {
            "name": "shootout-seqhash",
            "value": 2629.236,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2628.8, 2629.2, 2630.3"
          },
          {
            "name": "shootout-sieve",
            "value": 300.26,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 300.0, 300.3, 300.5"
          },
          {
            "name": "shootout-switch",
            "value": 46.072,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.1, 46.1, 46.2"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.006,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.0, 1.0, 1.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.401,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "2af7af0a0d3611cf407e9734976cc73a5fb10b77",
          "message": "Skip storing values dead after a flush\n\nA flush stored every dirty value. The dry run now solves liveness over\nthe function's blocks, backward to a fixpoint: a branch keeps what its\ntargets read, a return its results, any other flush (a call, an exit\nto the interpreter) everything. A flush stores only what stays live;\neviction drops a value the next flush would not keep.\n\nTwo orderings matter within an op: aliases are copied before the flush\nis recorded, as they read before it; a write counts after the op's\nflushes, as an exit's result is written after it. Functions whose bit\nsets would pass a budget skip liveness and store as before.\n\nfib2 790 -> 740 ms, gimli 1.26 -> 1.18 ms. Compiling the 2182 Go\nbinary: 3.3 -> 4.1 s.",
          "timestamp": "2026-12-28T22:19:14+01:00",
          "tree_id": "a882a2ffbc54efa0c74b06af4a278c35a4ea10ca",
          "url": "https://github.com/evacchi/bloody-wasm/commit/2af7af0a0d3611cf407e9734976cc73a5fb10b77"
        },
        "date": 1798493026776,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.323,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.3, 167.3, 167.5"
          },
          {
            "name": "shootout-ctype",
            "value": 439.294,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 439.3, 439.3, 439.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 3634.933,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3634.2, 3634.9, 3635.4"
          },
          {
            "name": "shootout-fib2",
            "value": 1302.959,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1302.2, 1303.0, 1307.9"
          },
          {
            "name": "shootout-gimli",
            "value": 1.992,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.0, 2.0, 2.0"
          },
          {
            "name": "shootout-heapsort",
            "value": 974.182,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 973.7, 974.2, 976.0"
          },
          {
            "name": "shootout-keccak",
            "value": 5.281,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-matrix",
            "value": 244.435,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 244.1, 244.4, 245.1"
          },
          {
            "name": "shootout-memmove",
            "value": 22.219,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.2, 22.2, 22.2"
          },
          {
            "name": "shootout-minicsv",
            "value": 742.238,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 742.0, 742.2, 743.1"
          },
          {
            "name": "shootout-random",
            "value": 141.053,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.0, 141.1, 141.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 3039.33,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3039.3, 3039.3, 3041.0"
          },
          {
            "name": "shootout-sieve",
            "value": 470.653,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 470.3, 470.7, 472.8"
          },
          {
            "name": "shootout-switch",
            "value": 47.899,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.8, 47.9, 48.0"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.139,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.1, 1.1, 1.1"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.551,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.5, 1.6, 1.6"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "298e63115b10fd052f8f2f014db8f35ac3eb98ba",
          "message": "Revert \"Skip storing values dead after a flush\"\n\nThis reverts commit 2af7af0. Liveness cost about 0.8 s of compile time\non the 2182 Go binary (3.3 -> 4.1 s) for 5% on fib2 and gimli only.\nKept in history for when the solver is cheaper.",
          "timestamp": "2026-12-28T22:20:51+01:00",
          "tree_id": "0127c15bcc27146064aa81dda456124feae4b9da",
          "url": "https://github.com/evacchi/bloody-wasm/commit/298e63115b10fd052f8f2f014db8f35ac3eb98ba"
        },
        "date": 1798493209310,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 127.538,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 127.4, 127.5, 127.7"
          },
          {
            "name": "shootout-ctype",
            "value": 341.696,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 341.7, 341.7, 341.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 3040.582,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3039.5, 3040.6, 3040.9"
          },
          {
            "name": "shootout-fib2",
            "value": 1107.457,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1107.5, 1107.5, 1107.5"
          },
          {
            "name": "shootout-gimli",
            "value": 1.735,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.7, 1.7, 1.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 908.977,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 908.9, 909.0, 909.7"
          },
          {
            "name": "shootout-keccak",
            "value": 3.422,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.4"
          },
          {
            "name": "shootout-matrix",
            "value": 160.722,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 160.6, 160.7, 160.8"
          },
          {
            "name": "shootout-memmove",
            "value": 16.415,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.4, 16.4, 16.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 520.055,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 520.0, 520.1, 521.7"
          },
          {
            "name": "shootout-random",
            "value": 149.716,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.7, 149.7, 149.8"
          },
          {
            "name": "shootout-seqhash",
            "value": 2627.664,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2627.6, 2627.7, 2629.4"
          },
          {
            "name": "shootout-sieve",
            "value": 300.483,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 300.5, 300.5, 300.6"
          },
          {
            "name": "shootout-switch",
            "value": 45.125,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.1, 45.1, 45.1"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.999,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.0, 1.0, 1.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.402,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "048c10897b7dee1f331fd4527dcafabbb79e9c1b",
          "message": "Call with bl and ret; skip a dying frame's stores\n\nNative calls branched with b and returned through the shadow stack with\nbr: the CPU predicted neither return. They now call with bl or blr and\nreturn with ret, which its return stack predicts; the shadow stack\nstill holds the return address, so exits resume as before.\n\nA return stored every dirty value, but the frame dies there, but for\nits results: values from the results up are now dropped (both\nbackends).\n\ned25519, whose hot spot is a small 128-bit multiply helper,\n2.40 -> 2.20 s; fib2 788 -> 742 ms.",
          "timestamp": "2026-12-28T22:35:25+01:00",
          "tree_id": "138ae1a1ec8d39fa89fa9443794d0276d7069344",
          "url": "https://github.com/evacchi/bloody-wasm/commit/048c10897b7dee1f331fd4527dcafabbb79e9c1b"
        },
        "date": 1798493892457,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.649,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.5, 167.6, 167.7"
          },
          {
            "name": "shootout-ctype",
            "value": 443.647,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 443.6, 443.6, 443.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 3632.375,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3632.0, 3632.4, 3632.7"
          },
          {
            "name": "shootout-fib2",
            "value": 1301.574,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1301.6, 1301.6, 1303.3"
          },
          {
            "name": "shootout-gimli",
            "value": 1.974,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.0, 2.0, 2.0"
          },
          {
            "name": "shootout-heapsort",
            "value": 975.506,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 974.8, 975.5, 975.6"
          },
          {
            "name": "shootout-keccak",
            "value": 5.297,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-matrix",
            "value": 244.755,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 244.7, 244.8, 245.6"
          },
          {
            "name": "shootout-memmove",
            "value": 21.587,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 21.6, 21.6, 21.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 729.635,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 728.6, 729.6, 731.3"
          },
          {
            "name": "shootout-random",
            "value": 141.276,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.2, 141.3, 141.3"
          },
          {
            "name": "shootout-seqhash",
            "value": 3064.074,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3063.1, 3064.1, 3065.5"
          },
          {
            "name": "shootout-sieve",
            "value": 470.674,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 470.5, 470.7, 471.5"
          },
          {
            "name": "shootout-switch",
            "value": 47.889,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.8, 47.9, 47.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.147,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.1, 1.1, 1.1"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.557,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "ee3c18362ddc6cdc4b059223cc2a2ace62d4c502",
          "message": "Add a Sightglass A/B comparison to bench\n\nShootout kernels hid regressions in real programs (bl/ret: hashset\n+40%). bench/sightglass.sh fetches 91 Sightglass modules, with their\ninputs, at a pinned commit; bench/compare.sh times two wasmbench builds\nover them, alternating runs, and reports per-program ratios and their\ngeometric mean, leaving out programs too noisy to judge.",
          "timestamp": "2026-12-29T09:53:32+01:00",
          "tree_id": "73de161e1d629ad7d905a587c3f06a0064084c61",
          "url": "https://github.com/evacchi/bloody-wasm/commit/ee3c18362ddc6cdc4b059223cc2a2ace62d4c502"
        },
        "date": 1798534818829,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 127.861,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 127.8, 127.9, 127.9"
          },
          {
            "name": "shootout-ctype",
            "value": 341.364,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 341.4, 341.4, 341.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 2757.28,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2743.3, 2757.3, 2757.4"
          },
          {
            "name": "shootout-fib2",
            "value": 1011.672,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1011.4, 1011.7, 1013.5"
          },
          {
            "name": "shootout-gimli",
            "value": 1.76,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.8, 1.8, 1.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 911.151,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 911.1, 911.2, 911.3"
          },
          {
            "name": "shootout-keccak",
            "value": 3.419,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.4"
          },
          {
            "name": "shootout-matrix",
            "value": 160.746,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 160.7, 160.7, 160.8"
          },
          {
            "name": "shootout-memmove",
            "value": 16.426,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.4, 16.4, 16.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 509.046,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 508.3, 509.0, 509.8"
          },
          {
            "name": "shootout-random",
            "value": 149.827,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.8, 149.8, 149.8"
          },
          {
            "name": "shootout-seqhash",
            "value": 2632.883,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2632.8, 2632.9, 2634.2"
          },
          {
            "name": "shootout-sieve",
            "value": 300.533,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 300.5, 300.5, 300.6"
          },
          {
            "name": "shootout-switch",
            "value": 45.277,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.2, 45.3, 45.3"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.999,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.0, 1.0, 1.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.404,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "73936813cc3ba630af409079afdca4bb6643d998",
          "message": "Run the Go, TinyGo and Zig stdlib tests nightly\n\nThese suites found bugs the spec tests missed (gimli's miscompile,\nWASI path handling) but ran only from scratch scripts. tests/stdlibs\nbuilds the test binaries as wazero's stdlibs suite does and runs them\nunder bloodywasm, failing on any result not in known-failures.txt\n(five TinyGo allocation-count tests). Nightly, not per push: the\nbuild needs three toolchains.",
          "timestamp": "2026-12-29T10:08:28+01:00",
          "tree_id": "3ebd0601fd68fb7e7f6d825a5e8ad51e4948e7c5",
          "url": "https://github.com/evacchi/bloody-wasm/commit/73936813cc3ba630af409079afdca4bb6643d998"
        },
        "date": 1798535505251,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 127.402,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 127.4, 127.4, 127.5"
          },
          {
            "name": "shootout-ctype",
            "value": 340.387,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 340.4, 340.4, 340.4"
          },
          {
            "name": "shootout-ed25519",
            "value": 2739.524,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2739.1, 2739.5, 2740.0"
          },
          {
            "name": "shootout-fib2",
            "value": 1010.26,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1010.0, 1010.3, 1010.3"
          },
          {
            "name": "shootout-gimli",
            "value": 1.739,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.7, 1.7, 1.7"
          },
          {
            "name": "shootout-heapsort",
            "value": 908.411,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 907.6, 908.4, 909.5"
          },
          {
            "name": "shootout-keccak",
            "value": 3.411,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.4"
          },
          {
            "name": "shootout-matrix",
            "value": 160.705,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 160.7, 160.7, 160.8"
          },
          {
            "name": "shootout-memmove",
            "value": 16.436,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.4, 16.4, 16.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 507.316,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 507.0, 507.3, 508.5"
          },
          {
            "name": "shootout-random",
            "value": 149.726,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.6, 149.7, 149.7"
          },
          {
            "name": "shootout-seqhash",
            "value": 2630.66,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2630.1, 2630.7, 2630.9"
          },
          {
            "name": "shootout-sieve",
            "value": 300.017,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 299.9, 300.0, 300.1"
          },
          {
            "name": "shootout-switch",
            "value": 45.466,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.4, 45.5, 45.5"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.0, 1.0, 1.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.4,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "fa846ed9b663f3bf099e7e3dd0f4aab43cf1ef8a",
          "message": "Compile test cases reproducibly\n\nwast2json records the script's path, a fresh temp directory on every\nbuild, so each rebuild rewrote every json file. Running it from that\ndirectory records the bare name instead.",
          "timestamp": "2026-12-29T19:25:13+01:00",
          "tree_id": "b5cb43d65dd35229ddb5926fc6781bbaa9adf0f8",
          "url": "https://github.com/evacchi/bloody-wasm/commit/fa846ed9b663f3bf099e7e3dd0f4aab43cf1ef8a"
        },
        "date": 1798568935138,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.214,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.1, 167.2, 167.4"
          },
          {
            "name": "shootout-ctype",
            "value": 440.257,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 440.2, 440.3, 440.3"
          },
          {
            "name": "shootout-ed25519",
            "value": 3641.174,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3641.0, 3641.2, 3642.2"
          },
          {
            "name": "shootout-fib2",
            "value": 1307.394,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1307.4, 1307.4, 1307.4"
          },
          {
            "name": "shootout-gimli",
            "value": 2.07,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.1, 2.1, 2.1"
          },
          {
            "name": "shootout-heapsort",
            "value": 968.092,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 968.0, 968.1, 968.8"
          },
          {
            "name": "shootout-keccak",
            "value": 5.29,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-matrix",
            "value": 244.644,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 244.6, 244.6, 245.3"
          },
          {
            "name": "shootout-memmove",
            "value": 22.299,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.3, 22.3, 22.3"
          },
          {
            "name": "shootout-minicsv",
            "value": 632.307,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 631.2, 632.3, 632.5"
          },
          {
            "name": "shootout-random",
            "value": 141.035,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.0, 141.0, 141.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 3179.839,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3179.5, 3179.8, 3181.5"
          },
          {
            "name": "shootout-sieve",
            "value": 474.673,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 474.3, 474.7, 474.9"
          },
          {
            "name": "shootout-switch",
            "value": 47.414,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.4, 47.4, 47.4"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.102,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.1, 1.1, 1.1"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.553,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      }
    ],
    "bloodywasm (x86-64, Intel(R) Xeon(R) 6975P-C)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "8f2dd3eb917524b7a3f2d19b3bfa3905edb991ee",
          "message": "Quote the CPU model step in bench.yml\n\nAn unquoted \": \" in the run line made the workflow invalid YAML, so\nthe benchmark run failed before starting.",
          "timestamp": "2026-12-29T21:48:13+01:00",
          "tree_id": "a41561e0915a9dce510bb86cd62df86d5df909b1",
          "url": "https://github.com/evacchi/bloody-wasm/commit/8f2dd3eb917524b7a3f2d19b3bfa3905edb991ee"
        },
        "date": 1798577397557,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 145.45,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 145.4, 145.5, 145.5"
          },
          {
            "name": "shootout-ctype",
            "value": 325.318,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 324.6, 325.3, 325.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 3478.684,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3471.7, 3478.7, 3481.7"
          },
          {
            "name": "shootout-fib2",
            "value": 1157.387,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1131.8, 1157.4, 1185.6"
          },
          {
            "name": "shootout-gimli",
            "value": 1.68,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.7, 1.8"
          },
          {
            "name": "shootout-heapsort",
            "value": 1136.702,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1135.0, 1136.7, 1137.5"
          },
          {
            "name": "shootout-keccak",
            "value": 6.779,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 6.8, 6.8, 6.8"
          },
          {
            "name": "shootout-matrix",
            "value": 178.148,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 178.0, 178.1, 178.3"
          },
          {
            "name": "shootout-memmove",
            "value": 13.826,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 13.7, 13.8, 14.1"
          },
          {
            "name": "shootout-minicsv",
            "value": 490.84,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 489.6, 490.8, 491.4"
          },
          {
            "name": "shootout-random",
            "value": 197.272,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 197.2, 197.3, 197.3"
          },
          {
            "name": "shootout-seqhash",
            "value": 2552.585,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2548.0, 2552.6, 2559.8"
          },
          {
            "name": "shootout-sieve",
            "value": 409.54,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 409.3, 409.5, 410.1"
          },
          {
            "name": "shootout-switch",
            "value": 47.802,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.7, 47.8, 47.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 0.844,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 0.8, 0.8, 0.8"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.278,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.3, 1.3, 1.3"
          }
        ]
      }
    ],
    "bloodywasm (arm64, Neoverse-N2)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "8f2dd3eb917524b7a3f2d19b3bfa3905edb991ee",
          "message": "Quote the CPU model step in bench.yml\n\nAn unquoted \": \" in the run line made the workflow invalid YAML, so\nthe benchmark run failed before starting.",
          "timestamp": "2026-12-29T21:48:13+01:00",
          "tree_id": "a41561e0915a9dce510bb86cd62df86d5df909b1",
          "url": "https://github.com/evacchi/bloody-wasm/commit/8f2dd3eb917524b7a3f2d19b3bfa3905edb991ee"
        },
        "date": 1798577472558,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.142,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.1, 167.1, 167.2"
          },
          {
            "name": "shootout-ctype",
            "value": 437.718,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 437.4, 437.7, 437.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 3635.685,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3635.5, 3635.7, 3636.3"
          },
          {
            "name": "shootout-fib2",
            "value": 1317.821,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1317.8, 1317.8, 1317.8"
          },
          {
            "name": "shootout-gimli",
            "value": 2.077,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.1, 2.1, 2.1"
          },
          {
            "name": "shootout-heapsort",
            "value": 968.397,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 967.7, 968.4, 968.4"
          },
          {
            "name": "shootout-keccak",
            "value": 5.287,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-matrix",
            "value": 245.018,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 244.7, 245.0, 246.1"
          },
          {
            "name": "shootout-memmove",
            "value": 22.509,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.5, 22.5, 22.5"
          },
          {
            "name": "shootout-minicsv",
            "value": 627.02,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 626.9, 627.0, 628.0"
          },
          {
            "name": "shootout-random",
            "value": 141.047,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.0, 141.0, 141.1"
          },
          {
            "name": "shootout-seqhash",
            "value": 3048.809,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3048.0, 3048.8, 3050.0"
          },
          {
            "name": "shootout-sieve",
            "value": 467.514,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 467.2, 467.5, 467.6"
          },
          {
            "name": "shootout-switch",
            "value": 47.408,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.4, 47.4, 47.4"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.117,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.1, 1.1, 1.1"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.556,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "6d31903b83bb9a41a5aab3a577ccbdc3bdcda729",
          "message": "Let host functions call back into Wasm\n\nA Host layer can't run Wasm: invoke needs Host, and Blood links neither\na service that needs itself nor a closure that recurses. Hosts such as\nGraalVM's loader need it: Java calls JavaScript, which calls Java.\n\nA served function pauses its run instead. Store.next returns the call to\nthe embedder, which has the whole Store until it answers, and may start\nruns of its own. Exceptions pass from a nested run to the one below.\nNative code already saved all it needs to resume at an exit; the\ninterpreter now keeps its frames where a later call finds them.\n\nhost_call and call_out are forced inline: with more callers the compiler\nstopped inlining them, and host calls took 20% longer. They now take 4%\nto 10% less than before.\n\nStore.release looks from the end, as the last held is usually the first\nreleased.",
          "timestamp": "2027-01-02T15:20:35+01:00",
          "tree_id": "d63cfac9a2564ab5e40302b9ec5c691ca2999053",
          "url": "https://github.com/evacchi/bloody-wasm/commit/6d31903b83bb9a41a5aab3a577ccbdc3bdcda729"
        },
        "date": 1798899969416,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 167.976,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 167.8, 168.0, 168.1"
          },
          {
            "name": "shootout-ctype",
            "value": 441.179,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 441.1, 441.2, 441.3"
          },
          {
            "name": "shootout-ed25519",
            "value": 3625.901,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3625.4, 3625.9, 3625.9"
          },
          {
            "name": "shootout-fib2",
            "value": 1295.076,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1294.7, 1295.1, 1296.3"
          },
          {
            "name": "shootout-gimli",
            "value": 1.979,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.0, 2.0, 2.0"
          },
          {
            "name": "shootout-heapsort",
            "value": 966.153,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 965.3, 966.2, 968.0"
          },
          {
            "name": "shootout-keccak",
            "value": 5.288,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 5.3, 5.3, 5.3"
          },
          {
            "name": "shootout-matrix",
            "value": 244.52,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 244.0, 244.5, 245.9"
          },
          {
            "name": "shootout-memmove",
            "value": 22.632,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 22.6, 22.6, 22.6"
          },
          {
            "name": "shootout-minicsv",
            "value": 644.58,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 644.2, 644.6, 645.8"
          },
          {
            "name": "shootout-random",
            "value": 141.04,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 141.0, 141.0, 141.0"
          },
          {
            "name": "shootout-seqhash",
            "value": 3047.843,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3047.4, 3047.8, 3048.5"
          },
          {
            "name": "shootout-sieve",
            "value": 483.946,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 483.9, 483.9, 484.5"
          },
          {
            "name": "shootout-switch",
            "value": 47.782,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 47.8, 47.8, 47.8"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.147,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.1, 1.1, 1.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.563,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          }
        ]
      }
    ],
    "bloodywasm (x86-64, AMD EPYC 9V74 80-Core Processor)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "c15e9f4ffa0f497f1a1bdebca9a3abcd9ce824a4",
          "message": "Allocate and access objects in native code\n\nEvery struct, array and cast op left native code for the interpreter,\nabout 16 ns each time. Now they are templates on arm64 and x86-64.\n\nNative code allocates by moving the top of the heap's current chunk. Only\nwhen the chunk is full does it exit, with JIT_REFILL: Blood collects or\ncuts a new chunk, and the allocation tries again. Registers are stored\nand reloaded on that path alone, so the usual one keeps them.\n\nCasts walk a table of each type's parent. Null references, bounds and\nfailed casts trap directly.\n\nAllocating a small object takes 6 ns instead of 29; a field or element\naccess, or a cast, under 1 ns instead of 16. Host calls are 2% slower.\n\nBulk array ops, array.new of v128 and casts to function types still exit.",
          "timestamp": "2027-01-02T11:53:40+01:00",
          "tree_id": "78aa0f03e8adcbc035b7ad85789fdb54d6504757",
          "url": "https://github.com/evacchi/bloody-wasm/commit/c15e9f4ffa0f497f1a1bdebca9a3abcd9ce824a4"
        },
        "date": 1798899066605,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 177.968,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 177.9, 178.0, 178.1"
          },
          {
            "name": "shootout-ctype",
            "value": 426.095,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 425.9, 426.1, 427.5"
          },
          {
            "name": "shootout-ed25519",
            "value": 7605.736,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7601.2, 7605.7, 7635.1"
          },
          {
            "name": "shootout-fib2",
            "value": 989.224,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 986.8, 989.2, 998.7"
          },
          {
            "name": "shootout-gimli",
            "value": 2.324,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.3, 2.3, 2.5"
          },
          {
            "name": "shootout-heapsort",
            "value": 1285.072,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1284.3, 1285.1, 1285.9"
          },
          {
            "name": "shootout-keccak",
            "value": 9.533,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9.5, 9.5, 9.6"
          },
          {
            "name": "shootout-matrix",
            "value": 266.248,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 266.2, 266.2, 267.8"
          },
          {
            "name": "shootout-memmove",
            "value": 19.941,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 19.9, 19.9, 20.1"
          },
          {
            "name": "shootout-minicsv",
            "value": 545.668,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 545.2, 545.7, 547.8"
          },
          {
            "name": "shootout-random",
            "value": 162.141,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 162.1, 162.1, 162.2"
          },
          {
            "name": "shootout-seqhash",
            "value": 3746.977,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3730.7, 3747.0, 3756.8"
          },
          {
            "name": "shootout-sieve",
            "value": 380.266,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 380.1, 380.3, 384.1"
          },
          {
            "name": "shootout-switch",
            "value": 50.438,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 50.2, 50.4, 53.9"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.176,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.74,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.7, 1.7, 1.7"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "6d31903b83bb9a41a5aab3a577ccbdc3bdcda729",
          "message": "Let host functions call back into Wasm\n\nA Host layer can't run Wasm: invoke needs Host, and Blood links neither\na service that needs itself nor a closure that recurses. Hosts such as\nGraalVM's loader need it: Java calls JavaScript, which calls Java.\n\nA served function pauses its run instead. Store.next returns the call to\nthe embedder, which has the whole Store until it answers, and may start\nruns of its own. Exceptions pass from a nested run to the one below.\nNative code already saved all it needs to resume at an exit; the\ninterpreter now keeps its frames where a later call finds them.\n\nhost_call and call_out are forced inline: with more callers the compiler\nstopped inlining them, and host calls took 20% longer. They now take 4%\nto 10% less than before.\n\nStore.release looks from the end, as the last held is usually the first\nreleased.",
          "timestamp": "2027-01-02T15:20:35+01:00",
          "tree_id": "d63cfac9a2564ab5e40302b9ec5c691ca2999053",
          "url": "https://github.com/evacchi/bloody-wasm/commit/6d31903b83bb9a41a5aab3a577ccbdc3bdcda729"
        },
        "date": 1798899889745,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 177.778,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 177.7, 177.8, 180.3"
          },
          {
            "name": "shootout-ctype",
            "value": 425.747,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 425.5, 425.7, 426.1"
          },
          {
            "name": "shootout-ed25519",
            "value": 7601.901,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 7597.8, 7601.9, 7608.6"
          },
          {
            "name": "shootout-fib2",
            "value": 989.102,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 987.5, 989.1, 990.1"
          },
          {
            "name": "shootout-gimli",
            "value": 2.315,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2.3, 2.3, 2.4"
          },
          {
            "name": "shootout-heapsort",
            "value": 1289.607,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1289.0, 1289.6, 1292.2"
          },
          {
            "name": "shootout-keccak",
            "value": 9.542,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 9.5, 9.5, 9.6"
          },
          {
            "name": "shootout-matrix",
            "value": 266.416,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 266.2, 266.4, 267.7"
          },
          {
            "name": "shootout-memmove",
            "value": 20.03,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 20.0, 20.0, 20.1"
          },
          {
            "name": "shootout-minicsv",
            "value": 545.601,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 544.9, 545.6, 546.7"
          },
          {
            "name": "shootout-random",
            "value": 162.213,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 162.1, 162.2, 170.5"
          },
          {
            "name": "shootout-seqhash",
            "value": 3721.73,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3720.9, 3721.7, 3726.9"
          },
          {
            "name": "shootout-sieve",
            "value": 377.343,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 377.3, 377.3, 379.7"
          },
          {
            "name": "shootout-switch",
            "value": 50.162,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 50.1, 50.2, 50.2"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.18,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.2, 1.2, 1.2"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.737,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.7, 1.7, 1.7"
          }
        ]
      }
    ],
    "bloodywasm (arm64, Neoverse-V3)": [
      {
        "commit": {
          "author": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "committer": {
            "email": "evacchi@users.noreply.github.com",
            "name": "Edoardo Vacchi",
            "username": "evacchi"
          },
          "distinct": true,
          "id": "c15e9f4ffa0f497f1a1bdebca9a3abcd9ce824a4",
          "message": "Allocate and access objects in native code\n\nEvery struct, array and cast op left native code for the interpreter,\nabout 16 ns each time. Now they are templates on arm64 and x86-64.\n\nNative code allocates by moving the top of the heap's current chunk. Only\nwhen the chunk is full does it exit, with JIT_REFILL: Blood collects or\ncuts a new chunk, and the allocation tries again. Registers are stored\nand reloaded on that path alone, so the usual one keeps them.\n\nCasts walk a table of each type's parent. Null references, bounds and\nfailed casts trap directly.\n\nAllocating a small object takes 6 ns instead of 29; a field or element\naccess, or a cast, under 1 ns instead of 16. Host calls are 2% slower.\n\nBulk array ops, array.new of v128 and casts to function types still exit.",
          "timestamp": "2027-01-02T11:53:40+01:00",
          "tree_id": "78aa0f03e8adcbc035b7ad85789fdb54d6504757",
          "url": "https://github.com/evacchi/bloody-wasm/commit/c15e9f4ffa0f497f1a1bdebca9a3abcd9ce824a4"
        },
        "date": 1798899131767,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "shootout-base64",
            "value": 129.398,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 129.3, 129.4, 129.6"
          },
          {
            "name": "shootout-ctype",
            "value": 345.8,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 345.8, 345.8, 345.8"
          },
          {
            "name": "shootout-ed25519",
            "value": 2747.756,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2747.6, 2747.8, 2748.8"
          },
          {
            "name": "shootout-fib2",
            "value": 1008.977,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1009.0, 1009.0, 1009.2"
          },
          {
            "name": "shootout-gimli",
            "value": 1.609,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.6, 1.6, 1.6"
          },
          {
            "name": "shootout-heapsort",
            "value": 906.565,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 905.0, 906.6, 908.4"
          },
          {
            "name": "shootout-keccak",
            "value": 3.414,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 3.4, 3.4, 3.4"
          },
          {
            "name": "shootout-matrix",
            "value": 160.791,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 160.8, 160.8, 160.8"
          },
          {
            "name": "shootout-memmove",
            "value": 16.417,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 16.4, 16.4, 16.4"
          },
          {
            "name": "shootout-minicsv",
            "value": 458.061,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 457.0, 458.1, 463.5"
          },
          {
            "name": "shootout-random",
            "value": 149.754,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 149.7, 149.8, 149.8"
          },
          {
            "name": "shootout-seqhash",
            "value": 2627.936,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 2627.3, 2627.9, 2628.2"
          },
          {
            "name": "shootout-sieve",
            "value": 322.86,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 322.8, 322.9, 322.9"
          },
          {
            "name": "shootout-switch",
            "value": 45.354,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 45.3, 45.4, 45.4"
          },
          {
            "name": "shootout-xblabla20",
            "value": 1.004,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.0, 1.0, 1.0"
          },
          {
            "name": "shootout-xchacha20",
            "value": 1.404,
            "unit": "ms",
            "extra": "median of 3 (warmup 0); samples ms: 1.4, 1.4, 1.4"
          }
        ]
      }
    ]
  }
}