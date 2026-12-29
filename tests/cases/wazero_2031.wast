;; wazero fuzzcases 2031 (internal/integration_test/fuzzcases, Test2031): float results of fuzzed function.
(module $M
  (type (;0;) (func (param i32) (result f32 f64)))
  (func (;0;) (type 0) (param i32) (result f32 f64)
    i32.const 1
    f32.convert_i32_s
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    i32.const 1
    f64.convert_i32_s
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c3c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.a0a7c7c7c7c7cp-863 (;=2.64637e-260;)
    i64.const 0
    i64.const 0
    i64.const 0
    i64.const 0
    i64.const 0
    i64.const 0
    i32.const 0
    f32.const -0x1.a3a3a2p+36 (;=-1.12646e+11;)
    f64.const -0x1.c41b44c4abff8p-791 (;=-1.35605e-238;)
    f64.const 0x1.c7c7c7c7c7c3fp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.const -0x1.658afep-39 (;=-2.5405e-12;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.79cb0d6961b45p+710 (;=7.94897e+213;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const -0x1.f7c7c7c7c7c7cp-775 (;=-9.90272e-234;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c3f7c7cp+968 (;=4.44172e+291;)
    f64.const 0x0p+0 (;=0;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    f64.const 0x1.c7c7c7c7c7c7cp+968 (;=4.44172e+291;)
    f32.demote_f64
    global.set 2
    global.get 2
    f64.promote_f32
    global.set 3
    global.get 3
    local.get 0
    i32.eqz
    if  ;; label = @1
      global.get 2
      global.get 3
      return
    end
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    global.get 1
    global.set 1
    global.get 1
    global.set 1
    global.get 1
    global.set 1
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    global.get 1
    i32.xor
    global.set 1
    global.get 0
    i64.xor
    global.set 0
    global.get 0
    i64.xor
    global.set 0
    global.get 0
    i64.xor
    global.set 0
    global.get 0
    i64.xor
    global.set 0
    global.get 0
    i64.xor
    global.set 0
    global.get 0
    i64.xor
    global.set 0
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    i64.reinterpret_f64
    global.get 0
    i64.xor
    global.set 0
    i32.reinterpret_f32
    global.get 1
    i32.xor
    global.set 1
    unreachable)
  (global (;0;) (mut i64) (i64.const 0))
  (global (;1;) (mut i32) (i32.const 0))
  (global (;2;) (mut f32) (f32.const 0x0p+0 (;=0;)))
  (global (;3;) (mut f64) (f64.const 0x0p+0 (;=0;)))
  (global (;4;) (mut f64) (f64.const 0x0p+0 (;=0;)))
  (export "" (func 0)))
(assert_return (invoke $M "" (i32.const 0)) (f32.const inf) (f64.const inf))
