window.BENCHMARK_DATA = {
  "lastUpdate": 1798476825246,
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
      }
    ]
  }
}