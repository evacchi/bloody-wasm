;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E, testcases/testcases.go): global get/set, mutable globals.

;; globals_get
(module $globals_get
  (type (;0;) (func (result i32 i64 f32 f64 v128)))
  (func (;0;) (type 0) (result i32 i64 f32 f64 v128)
    global.get 0
    global.get 1
    global.get 2
    global.get 3
    global.get 4)
  (global (;0;) i32 (i32.const -2147483648))
  (global (;1;) i64 (i64.const -9223372036854775808))
  (global (;2;) f32 (f32.const 0x1.fffffep+127 (;=3.40282e+38;)))
  (global (;3;) f64 (f64.const 0x1.fffffffffffffp+1023 (;=1.79769e+308;)))
  (global (;4;) v128 (v128.const i32x4 0x000004d2 0x00000000 0x0000162e 0x00000000))
  (export "f" (func 0)))
(assert_return (invoke $globals_get "f") (i32.const 2147483648) (i64.const 9223372036854775808) (f32.const 0x1.fffffe0000000p+127) (f64.const 0x1.fffffffffffffp+1023) (v128.const i64x2 1234 5678))

;; globals_set
(module $globals_set
  (type (;0;) (func (result i32 i64 f32 f64 v128)))
  (func (;0;) (type 0) (result i32 i64 f32 f64 v128)
    i32.const 1
    global.set 0
    global.get 0
    i64.const 2
    global.set 1
    global.get 1
    f32.const 0x1.8p+1 (;=3;)
    global.set 2
    global.get 2
    f64.const 0x1p+2 (;=4;)
    global.set 3
    global.get 3
    v128.const i32x4 0x0000000a 0x00000000 0x00000014 0x00000000
    global.set 4
    global.get 4)
  (global (;0;) (mut i32) (i32.const 0))
  (global (;1;) (mut i64) (i64.const 0))
  (global (;2;) (mut f32) (f32.const 0x0p+0 (;=0;)))
  (global (;3;) (mut f64) (f64.const 0x0p+0 (;=0;)))
  (global (;4;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (export "f" (func 0)))
(assert_return (invoke $globals_set "f") (i32.const 1) (i64.const 2) (f32.const 0x1.8000000000000p+1) (f64.const 0x1.0000000000000p+2) (v128.const i64x2 10 20))

;; globals_mutable
(module $globals_mutable
  (type (;0;) (func (result i32 i64 f32 f64 i32 i64 f32 f64)))
  (type (;1;) (func))
  (func (;0;) (type 0) (result i32 i64 f32 f64 i32 i64 f32 f64)
    global.get 0
    global.get 1
    global.get 2
    global.get 3
    call 1
    global.get 0
    global.get 1
    global.get 2
    global.get 3)
  (func (;1;) (type 1)
    i32.const 1
    global.set 0
    i64.const 2
    global.set 1
    f32.const 0x1.8p+1 (;=3;)
    global.set 2
    f64.const 0x1p+2 (;=4;)
    global.set 3
    return)
  (global (;0;) (mut i32) (i32.const 100))
  (global (;1;) (mut i64) (i64.const 200))
  (global (;2;) (mut f32) (f32.const 0x1.2cp+8 (;=300;)))
  (global (;3;) (mut f64) (f64.const 0x1.9p+8 (;=400;)))
  (export "f" (func 0)))
(assert_return (invoke $globals_mutable "f") (i32.const 100) (i64.const 200) (f32.const 0x1.2c00000000000p+8) (f64.const 0x1.9000000000000p+8) (i32.const 1) (i64.const 2) (f32.const 0x1.8000000000000p+1) (f64.const 0x1.0000000000000p+2))
