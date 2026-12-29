;; wazero fuzzcases 1054 (internal/integration_test/fuzzcases, Test1054): start function memory state matches across engines.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 1000
    i32.const 1000
    i32.const 1000
    memory.fill)
  (memory (;0;) 1 2)
  (start 0)
  (export "__mem" (memory 0)))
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
(assert_return (invoke $peek "pages") (i32.const 1))
(assert_return (invoke $peek "hash") (i64.const 6951536765029621229))
