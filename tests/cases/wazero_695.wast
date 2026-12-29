;; wazero fuzzcases 695 (internal/integration_test/fuzzcases, Test695): i8x16/i16x8 extract on out-of-bounds load traps.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    v128.const i32x4 0x0000ff00 0x00000000 0x00000000 0x00000000
    i8x16.extract_lane_s 1
    v128.load32_zero offset=1 align=1
    unreachable)
  (func (;1;) (type 0)
    v128.const i32x4 0xffff0000 0x00000000 0x00000000 0x00000000
    i16x8.extract_lane_s 1
    v128.load32_zero offset=1 align=1
    unreachable)
  (memory (;0;) 1 1)
  (export "i8x16s" (func 0))
  (export "i16x8s" (func 1)))
(assert_trap (invoke $M "i8x16s") "out of bounds memory access")
(assert_trap (invoke $M "i16x8s") "out of bounds memory access")
