;; wazero fuzzcases 2084 (internal/integration_test/fuzzcases, Test2084): differential: exports, mutable globals, memory.
(module $M
  (type (;0;) (func (param i32 f64)))
  (func (;0;) (type 0) (param i32 f64)
    (local i32 f32 f32)
    i32.const 0
    if  ;; label = @1
      unreachable
    end
    f32.const 0x0p+0 (;=0;)
    memory.size
    f32.load offset=93531 align=2
    f32.max
    i32.reinterpret_f32
    i32.const 0
    i32.xor
    global.set 0)
  (memory (;0;) 6 8)
  (global (;0;) (mut i32) (i32.const 0))
  (export "" (func 0))
  (export "__mem" (memory 0)))
(assert_return (invoke $M "" (i32.const 0) (f64.const 0x0.0p+0)))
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
(assert_return (invoke $peek "pages") (i32.const 6))
(assert_return (invoke $peek "hash") (i64.const 7548049075649717029))
