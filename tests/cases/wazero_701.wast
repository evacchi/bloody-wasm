;; wazero fuzzcases 701 (internal/integration_test/fuzzcases, Test701): extend8_s/extend16_s on out-of-bounds load traps.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 65535
    i32.extend16_s
    v128.load16x4_u offset=1 align=1
    unreachable)
  (func (;1;) (type 0)
    i32.const 255
    i32.extend8_s
    v128.load16x4_u offset=1 align=1
    unreachable)
  (memory (;0;) 1 1)
  (export "i32.extend16_s" (func 0))
  (export "i32.extend8_s" (func 1)))
(assert_trap (invoke $M "i32.extend16_s") "out of bounds memory access")
(assert_trap (invoke $M "i32.extend8_s") "out of bounds memory access")
