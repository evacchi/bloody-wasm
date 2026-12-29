;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E, testcases/testcases.go): empty, return, select, swap, const and unreachable bodies.

;; empty
(module $empty
  (type (;0;) (func))
  (func (;0;) (type 0))
  (export "f" (func 0)))
(assert_return (invoke $empty "f"))

;; only_return
(module $only_return
  (type (;0;) (func))
  (func (;0;) (type 0)
    return)
  (export "f" (func 0)))
(assert_return (invoke $only_return "f"))

;; selects
(module $selects
  (type (;0;) (func (param i32 i32 i64 i64 f32 f32 f64 f64) (result i32 i64 f32 f64)))
  (func (;0;) (type 0) (param i32 i32 i64 i64 f32 f32 f64 f64) (result i32 i64 f32 f64)
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    i64.eq
    select
    local.get 2
    local.get 3
    local.get 1
    select (result i64)
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    f64.gt
    select (result f32)
    local.get 6
    local.get 7
    local.get 4
    local.get 5
    f32.ne
    select (result f64))
  (export "f" (func 0)))
(assert_return (invoke $selects "f" (i32.const 0) (i32.const 1) (i64.const 200) (i64.const 100) (f32.const 0x1.8000000000000p+1) (f32.const 0x1.4000000000000p+3) (f64.const -0x1.ed9999999999ap+6) (f64.const -0x1.2a05f20000000p+33)) (i32.const 1) (i64.const 200) (f32.const 0x1.8000000000000p+1) (f64.const -0x1.ed9999999999ap+6))

;; swap
(module $swap
  (type (;0;) (func (param i32 i32) (result i32 i32)))
  (func (;0;) (type 0) (param i32 i32) (result i32 i32)
    local.get 1
    local.get 0)
  (export "f" (func 0)))
(assert_return (invoke $swap "f" (i32.const 4294967295) (i32.const 2147483647)) (i32.const 2147483647) (i32.const 4294967295))

;; consts
(module $consts
  (type (;0;) (func (result i32 i64 f32 f64)))
  (func (;0;) (type 0) (result i32 i64 f32 f64)
    i32.const 1
    i64.const 2
    f32.const 0x1p+5 (;=32;)
    f64.const 0x1p+6 (;=64;))
  (export "f" (func 0)))
(assert_return (invoke $consts "f") (i32.const 1) (i64.const 2) (f32.const 0x1.0000000000000p+5) (f64.const 0x1.0000000000000p+6))

;; unreachable
(module $unreachable
  (type (;0;) (func))
  (func (;0;) (type 0)
    unreachable)
  (export "f" (func 0)))
(assert_trap (invoke $unreachable "f") "unreachable")
