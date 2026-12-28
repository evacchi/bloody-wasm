window.BENCHMARK_DATA = {
  "lastUpdate": 1798480749148,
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
      }
    ]
  }
}