;; wazero fuzzcases 1817 (internal/integration_test/fuzzcases, Test1817): v128.store memory layout.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 0
    v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
    v128.store32_lane offset=15616 align=2 1
    i32.const 0
    v128.load32_splat offset=15616 align=2
    global.set 0)
  (memory (;0;) 1 1)
  (global (;0;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (export "" (func 0))
  (export "__g0" (global 0))
  (export "__mem" (memory 0)))
(assert_return (invoke $M ""))
(assert_return (get $M "__g0") (v128.const i64x2 9223372039002259456 9223372039002259456))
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
(assert_return (invoke $peek "load64" (i32.const 15616)) (i64.const 2147483648))
(assert_return (invoke $peek "load64" (i32.const 15624)) (i64.const 0))
