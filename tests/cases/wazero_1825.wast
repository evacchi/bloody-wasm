;; wazero fuzzcases 1825 (internal/integration_test/fuzzcases, Test1825): replace_lane temporary registers.
(module $M
  (type (;0;) (func (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)))
  (type (;1;) (func))
  (type (;2;) (func))
  (func (;0;) (type 0) (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    f64.const -nan:0xfffffffffffff (;=nan;)
    f64.const -nan:0xfffffffffffff (;=nan;)
    f64.const -nan:0xfffffffffffff (;=nan;)
    f64.const -nan:0xfffffffffffff (;=nan;)
    f64.const 0x1.72727ffffffffp-397 (;=4.4831e-120;)
    f64.const 0x1.7272727272727p-397 (;=4.48309e-120;)
    f64.const 0x1.f272727272727p-1008 (;=7.09812e-304;)
    f64.const 0x0p+0 (;=0;)
    f64.const -nan:0xfff5700000101 (;=nan;)
    f64.const -0x1.7ffffffffffffp+1011 (;=-3.29167e+304;)
    f64.const -nan:0xfffffffffffff (;=nan;)
    f64.const -0x1.fffffffffffffp+864 (;=-2.46006e+260;)
    f64.const 0x1.72727272727f4p-397 (;=4.48309e-120;)
    f64.const -nan:0xfffff27272727 (;=nan;)
    f64.const 0x1.7272727ffffffp-397 (;=4.48309e-120;)
    f64.const 0x1.7272727272727p-397 (;=4.48309e-120;))
  (func (;1;) (type 0) (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    v128.const i32x4 0x2e2e2e60 0x00ffffd2 0xffffffff 0xffffffff
    f64.const 0x1.fffffffffep-1035 (;=5.43231e-312;)
    f64x2.replace_lane 0
    call 0
    f64x2.splat
    i32x4.extract_lane 0
    ref.null extern
    call 0
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    drop
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    drop
    global.get 5
    i32.xor
    global.set 5
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    i64.reinterpret_f64
    global.get 4
    i64.xor
    global.set 4
    global.get 6
    v128.xor
    global.set 6
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x0p+0 (;=0;))
  (table (;0;) 1000 1000 externref)
  (table (;1;) 996 996 externref)
  (memory (;0;) 0 6)
  (global (;0;) (mut i32) (i32.const 1768515945))
  (global (;1;) (mut funcref) (ref.func 0))
  (global (;2;) (mut f64) (f64.const -nan:0xb76ffffffffff (;=nan;)))
  (global (;3;) (mut f64) (f64.const 0x1.fffffffffep-1035 (;=5.43231e-312;)))
  (global (;4;) (mut i64) (i64.const 0))
  (global (;5;) (mut i32) (i32.const 0))
  (global (;6;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (global (;7;) (mut i32) (i32.const 1000))
  (export "" (func 1))
  (export "__g6" (global 6)))
(assert_return (invoke $M "") (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0) (f64.const 0x0.0p+0))
(assert_return (get $M "__g6") (v128.const i64x2 1099511627775 18446744073709551615))
