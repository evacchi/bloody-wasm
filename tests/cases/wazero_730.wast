;; wazero fuzzcases 730 (internal/integration_test/fuzzcases, Test730): f32x4/f64x2 min/max sign of zeros.
(module $M
  (type (;0;) (func (result v128)))
  (func (;0;) (type 0) (result v128)
    v128.const i32x4 0x80000000 0x80000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x80000000 0x80000000 0x80000000
    f32x4.max)
  (func (;1;) (type 0) (result v128)
    v128.const i32x4 0x80000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x80000000 0x80000000
    f32x4.min)
  (func (;2;) (type 0) (result v128)
    v128.const i32x4 0x00000000 0x80000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x80000000
    f64x2.max)
  (func (;3;) (type 0) (result v128)
    v128.const i32x4 0x00000000 0x80000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x80000000
    f64x2.min)
  (func (;4;) (type 0) (result v128)
    v128.const i32x4 0x00000000 0x80000000 0x00000000 0x80000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x80000000
    f64x2.max)
  (func (;5;) (type 0) (result v128)
    v128.const i32x4 0x00000000 0x80000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f64x2.min)
  (export "f32x4.max" (func 0))
  (export "f32x4.min" (func 1))
  (export "f64x2.max" (func 2))
  (export "f64x2.min" (func 3))
  (export "f64x2.max/mix" (func 4))
  (export "f64x2.min/mix" (func 5)))
(assert_return (invoke $M "f32x4.max") (v128.const i64x2 9223372036854775808 0))
(assert_return (invoke $M "f32x4.min") (v128.const i64x2 2147483648 9223372039002259456))
(assert_return (invoke $M "f64x2.max") (v128.const i64x2 0 0))
(assert_return (invoke $M "f64x2.min") (v128.const i64x2 9223372036854775808 9223372036854775808))
(assert_return (invoke $M "f64x2.max/mix") (v128.const i64x2 0 9223372036854775808))
(assert_return (invoke $M "f64x2.min/mix") (v128.const i64x2 9223372036854775808 0))
