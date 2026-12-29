;; wazero fuzzcases 709 (internal/integration_test/fuzzcases, Test709): f64x2.promote_low_f32x4 yields nonzero lanes.
(module $M
  (type (;0;) (func (result v128)))
  (func (;0;) (type 0) (result v128)
    v128.const i32x4 0xffffffff 0xffffffff 0x00000000 0x00000000
    f64x2.promote_low_f32x4)
  (export "f64x2.promote_low_f32x4" (func 0)))
(assert_return (invoke $M "f64x2.promote_low_f32x4") (v128.const i64x2 18446744073172680704 18446744073172680704))
