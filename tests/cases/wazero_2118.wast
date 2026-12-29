;; wazero fuzzcases 2118 (internal/integration_test/fuzzcases, Test2118): differential: exports, mutable globals, memory.
(module $M
  (type (;0;) (func (param i32 i32 i32 i32 i32 i64 i32 i32 i32)))
  (func (;0;) (type 0) (param i32 i32 i32 i32 i32 i64 i32 i32 i32)
    (local v128)
    f64.const -0x1.34dbf7bd7ba6p+771 (;=-1.49847e+232;)
    i32.const 0
    i64.const 0
    i64.store offset=72462
    local.get 7
    i64.const 0
    i64.store offset=72462
    i32.const 0
    i64.const 0
    i64.store offset=6876
    i32.const 1
    i64.const 1
    i64.store offset=31806 align=1
    i32.const 1
    i64.const 1
    i64.store offset=72462
    local.get 7
    i64.const 0
    i64.store offset=72462
    i32.const 1
    i64.const 1
    i64.store offset=72462
    i32.const -8476938
    memory.grow
    memory.grow
    i32.ctz
    local.get 7
    i64.const 0
    i64.store offset=72462
    unreachable)
  (memory (;0;) 2 7)
  (export "" (func 0))
  (export "__mem" (memory 0)))
(assert_trap (invoke $M "" (i32.const 0) (i32.const 0) (i32.const 0) (i32.const 0) (i32.const 0) (i64.const 0) (i32.const 0) (i32.const 0) (i32.const 0)) "unreachable")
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
(assert_return (invoke $peek "pages") (i32.const 2))
(assert_return (invoke $peek "hash") (i64.const 17229605040789332773))
