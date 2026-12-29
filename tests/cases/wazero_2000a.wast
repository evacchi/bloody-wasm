;; wazero fuzzcases 2000a (internal/integration_test/fuzzcases, Test2000a): fuzzed function runs without error.
(module $M
  (type (;0;) (func (param i32) (result i64)))
  (func (;0;) (type 0) (param i32) (result i64)
    i32.const 0
    if  ;; label = @1
      unreachable
    end
    f32.const -0x1.79f386p+113 (;=-1.53315e+34;)
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u
    f32.convert_i64_u
    i64.trunc_sat_f32_u)
  (export "" (func 0)))
(assert_return (invoke $M "" (i32.const 0)) (i64.const 0))
