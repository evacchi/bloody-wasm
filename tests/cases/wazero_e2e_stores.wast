;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E_stores, TestE2E_reexported_memory): store widths and a memory re-exported through two modules.

;; TestE2E_stores (testcases.MemoryStores); the memory export is added to read it back.
(module $M
  (type (;0;) (func (param i32 i64 f32 f64)))
  (func (;0;) (type 0) (param i32 i64 f32 f64)
    i32.const 0
    local.get 0
    i32.store
    i32.const 8
    local.get 1
    i64.store
    i32.const 16
    local.get 2
    f32.store
    i32.const 24
    local.get 3
    f64.store
    i32.const 32
    local.get 0
    i32.store8
    i32.const 40
    local.get 0
    i32.store16
    i32.const 48
    local.get 1
    i64.store8
    i32.const 56
    local.get 1
    i64.store16
    i32.const 64
    local.get 1
    i64.store32)
  (memory (;0;) 1)
  (export "f" (func 0))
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
(assert_return (invoke $M "f" (i32.const 0) (i64.const 0) (f32.const 0x0.0p+0) (f64.const 0x0.0p+0)))
(assert_return (invoke $peek "load64" (i32.const 0)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 8)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 16)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 24)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 32)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 40)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 48)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 56)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 64)) (i64.const 0))
(assert_return (invoke $M "f" (i32.const 1) (i64.const 2) (f32.const 0x1.8000000000000p+1) (f64.const 0x1.0000000000000p+2)))
(assert_return (invoke $peek "load64" (i32.const 0)) (i64.const 1))
(assert_return (invoke $peek "load64" (i32.const 8)) (i64.const 2))
(assert_return (invoke $peek "load64" (i32.const 16)) (i64.const 1077936128))
(assert_return (invoke $peek "load64" (i32.const 24)) (i64.const 4616189618054758400))
(assert_return (invoke $peek "load64" (i32.const 32)) (i64.const 1))
(assert_return (invoke $peek "load64" (i32.const 40)) (i64.const 1))
(assert_return (invoke $peek "load64" (i32.const 48)) (i64.const 2))
(assert_return (invoke $peek "load64" (i32.const 56)) (i64.const 2))
(assert_return (invoke $peek "load64" (i32.const 64)) (i64.const 2))
(assert_return (invoke $M "f" (i32.const 4294967295) (i64.const 18446744073709551615) (f32.const nan:0x400000) (f64.const nan:0x8000000000001)))
(assert_return (invoke $peek "load64" (i32.const 0)) (i64.const 4294967295))
(assert_return (invoke $peek "load64" (i32.const 8)) (i64.const 18446744073709551615))
(assert_return (invoke $peek "load64" (i32.const 16)) (i64.const 2143289344))
(assert_return (invoke $peek "load64" (i32.const 24)) (i64.const 9221120237041090561))
(assert_return (invoke $peek "load64" (i32.const 32)) (i64.const 255))
(assert_return (invoke $peek "load64" (i32.const 40)) (i64.const 65535))
(assert_return (invoke $peek "load64" (i32.const 48)) (i64.const 255))
(assert_return (invoke $peek "load64" (i32.const 56)) (i64.const 65535))
(assert_return (invoke $peek "load64" (i32.const 64)) (i64.const 4294967295))
(assert_return (invoke $M "f" (i32.const 2147483648) (i64.const 9223372036854775808) (f32.const 0x1.8000000000000p+1) (f64.const 0x1.0000000000000p+2)))
(assert_return (invoke $peek "load64" (i32.const 0)) (i64.const 2147483648))
(assert_return (invoke $peek "load64" (i32.const 8)) (i64.const 9223372036854775808))
(assert_return (invoke $peek "load64" (i32.const 16)) (i64.const 1077936128))
(assert_return (invoke $peek "load64" (i32.const 24)) (i64.const 4616189618054758400))
(assert_return (invoke $peek "load64" (i32.const 32)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 40)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 48)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 56)) (i64.const 0))
(assert_return (invoke $peek "load64" (i32.const 64)) (i64.const 0))

;; TestE2E_reexported_memory: m3 grows m1's memory through m2's re-export.
(module $m1 (memory (export "mem") 1))
(register "m1" $m1)
(module $m2 (import "m1" "mem" (memory 1)) (export "mem2" (memory 0)))
(register "m2" $m2)
(module $m3
  (import "m2" "mem2" (memory 1))
  (func (export "f") (result i32) (memory.grow (i32.const 10))))
(assert_return (invoke $m3 "f") (i32.const 1))
(module $size (import "m1" "mem" (memory 1)) (func (export "pages") (result i32) (memory.size)))
(assert_return (invoke $size "pages") (i32.const 11))
