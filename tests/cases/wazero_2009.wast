;; wazero fuzzcases 2009 (internal/integration_test/fuzzcases, Test2009): fuzzed function returns 0.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    f32.const -0x1.e1d94ap+60 (;=-2.17005e+18;)
    f32.const 0x1p+0 (;=1;)
    f32.ge
    f32.convert_i32_u
    f32.const -0x1.f74b1p+36 (;=-1.35102e+11;)
    f32.const -0x1.f74b1p+36 (;=-1.35102e+11;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x1.28608ep-26 (;=1.72514e-08;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    i32.const 0
    f32.convert_i32_u
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x1p+0 (;=1;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x1p+0 (;=1;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.const 0x0p+0 (;=0;)
    f32.ge
    f32.convert_i32_u
    f32.trunc
    global.set 2
    global.get 2
    f32.const 0x1p+0 (;=1;)
    i32.const 1
    select
    f32.const 0x0p+0 (;=0;)
    f32.copysign
    global.set 1
    global.get 1
    i64.trunc_f32_s
    global.set 0
    i32.reinterpret_f32)
  (global (;0;) (mut i64) (i64.const 0))
  (global (;1;) (mut f32) (f32.const 0x1p+1 (;=2;)))
  (global (;2;) (mut f32) (f32.const 0x1p+1 (;=2;)))
  (global (;3;) (mut i32) (i32.const 2))
  (export "" (func 0)))
(assert_return (invoke $M "") (i32.const 0))
