;; wazero fuzzcases 696 (internal/integration_test/fuzzcases, Test696): select and typed select on v128 with various i32 conditions.
(module $M
  (type (;0;) (func))
  (type (;1;) (func (param i32) (result v128)))
  (func (;0;) (type 0))
  (func (;1;) (type 1) (param i32) (result v128)
    v128.const i32x4 0xffffffff 0xffffffff 0xeeeeeeee 0xeeeeeeee
    v128.const i32x4 0x11111111 0x11111111 0x22222222 0x22222222
    local.get 0
    call 0
    select)
  (func (;2;) (type 1) (param i32) (result v128)
    v128.const i32x4 0xffffffff 0xffffffff 0xeeeeeeee 0xeeeeeeee
    v128.const i32x4 0x11111111 0x11111111 0x22222222 0x22222222
    local.get 0
    call 0
    select (result v128))
  (export "select" (func 1))
  (export "typed select" (func 2)))
(assert_return (invoke $M "select" (i32.const 32)) (v128.const i64x2 18446744073709551615 17216961135462248174))
(assert_return (invoke $M "select" (i32.const 1)) (v128.const i64x2 18446744073709551615 17216961135462248174))
(assert_return (invoke $M "select" (i32.const 0)) (v128.const i64x2 1229782938247303441 2459565876494606882))
(assert_return (invoke $M "select" (i32.const 16777215)) (v128.const i64x2 18446744073709551615 17216961135462248174))
(assert_return (invoke $M "select" (i32.const 16776960)) (v128.const i64x2 18446744073709551615 17216961135462248174))
(assert_return (invoke $M "select" (i32.const 0)) (v128.const i64x2 1229782938247303441 2459565876494606882))
(assert_return (invoke $M "typed select" (i32.const 1)) (v128.const i64x2 18446744073709551615 17216961135462248174))
(assert_return (invoke $M "typed select" (i32.const 0)) (v128.const i64x2 1229782938247303441 2459565876494606882))
