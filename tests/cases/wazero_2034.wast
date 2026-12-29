;; wazero fuzzcases 2034 (internal/integration_test/fuzzcases, Test2034): i8x16 result of fuzzed function.
(module $M
  (type (;0;) (func (param i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i64 i64) (result f64 f32 i64 i64 i64)))
  (func (;0;) (type 0) (param i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32 i64 i64) (result f64 f32 i64 i64 i64)
    (local f64 f64 f64)
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 0
    local.get 6
    local.set 12
    f32.const 0x1.f93f78p+8 (;=505.248;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 15
    i32.const 1
    f32.reinterpret_i32
    i64.trunc_f32_u
    local.set 12
    f32.const 0x1.0b4948p-118 (;=3.14193e-36;)
    i64.trunc_f32_s
    local.set 12
    f32.const 0x0p+0 (;=0;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 12
    f32.const -0x1.494948p-54 (;=-7.14026e-17;)
    i64.trunc_f32_u
    local.set 12
    f32.const 0x0p+0 (;=0;)
    i64.trunc_f32_u
    local.set 15
    global.get 0
    global.set 0
    f64.const 0x1.f0f280f0f280fp-783 (;=3.81578e-236;)
    f32.const 0x0p+0 (;=0;)
    i64.const 0
    i64.const 0
    i64.const 0)
  (global (;0;) (mut i64) (i64.const 0))
  (export "" (func 0)))
(assert_return (invoke $M "" (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i64.const 0) (i32.const 0) (i64.const 0) (i64.const 0)) (f64.const 0x1.f0f280f0f280fp-783) (f32.const 0x0.0p+0) (i64.const 0) (i64.const 0) (i64.const 0))
