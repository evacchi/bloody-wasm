;; wazero fuzzcases 2096 (internal/integration_test/fuzzcases, Test2096): differential: exports, mutable globals, memory.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const -1
    v128.const i32x4 0x7e7e7e7e 0x00000006 0x00000000 0x7e7e7e7e
    v128.store align=1)
  (memory (;0;) 7 10)
  (export "" (func 0))
  (export "__mem" (memory 0)))
(assert_trap (invoke $M "") "out of bounds memory access")
(register "M" $M)
(module $peek
  (import "M" "__mem" (memory 0))
  (func (export "load64") (param i32) (result i64) (i64.load (local.get 0)))
  (func (export "pages") (result i32) (memory.size))
  ;; FNV-1a over 8-byte words of the whole memory.
  (func (export "hash") (result i64) (local $i i32) (local $h i64)
    (local.set $h (i64.const 0xcbf29ce484222325))
    (block $done
      (loop $next
        (br_if $done (i32.ge_u (local.get $i) (i32.mul (memory.size) (i32.const 65536))))
        (local.set $h (i64.mul (i64.xor (local.get $h) (i64.load (local.get $i))) (i64.const 0x100000001b3)))
        (local.set $i (i32.add (local.get $i) (i32.const 8)))
        (br $next)))
    (local.get $h)))
(assert_return (invoke $peek "pages") (i32.const 7))
(assert_return (invoke $peek "hash") (i64.const 10850985924180026149))
