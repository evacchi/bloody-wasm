;; wazero fuzzcases 2007 (internal/integration_test/fuzzcases, Test2007): integer overflow trap.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 92406676
    i32.extend8_s
    f32.convert_i32_u
    i32.trunc_f32_s
    unreachable)
  (export "" (func 0)))
(assert_trap (invoke $M "") "integer overflow")
