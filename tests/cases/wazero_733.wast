;; wazero fuzzcases 733 (internal/integration_test/fuzzcases, Test733): i64.store at a high offset; out of bounds and past 2GiB.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 256
    i32.load offset=4294967291
    drop)
  (func (;1;) (type 0)
    i32.const 32769
    memory.grow
    drop
    i32.const 256
    i64.const -1
    i64.store offset=2147483648)
  (memory (;0;) 1 32770)
  (export "out of bounds" (func 0))
  (export "store higher offset" (func 1))
  (export "" (func 0))
  (export "__mem" (memory 0)))
(assert_trap (invoke $M "out of bounds") "out of bounds memory access")
(assert_return (invoke $M "store higher offset"))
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
(assert_return (invoke $peek "load64" (i32.const 2147483904)) (i64.const 18446744073709551615))
