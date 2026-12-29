;; wazero fuzzcases 2001 (internal/integration_test/fuzzcases, Test2001): fuzzed function runs without error.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    f32.const 0x1.123e18p+18 (;=280824;)
    i64.trunc_f32_s
    f64.convert_i64_s
    drop)
  (export "" (func 0)))
(assert_return (invoke $M ""))
