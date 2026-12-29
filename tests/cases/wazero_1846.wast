;; wazero fuzzcases 1846 (internal/integration_test/fuzzcases, Test1846): f64 result stored to a v128 global.
(module $M
  (type (;0;) (func (result f64 f64 f32 f64 f64 f32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)))
  (type (;1;) (func (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)))
  (type (;2;) (func))
  (func (;0;) (type 1) (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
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
  (func (;1;) (type 2)
    (local f64 f64 i32)
    i32.const 0
    if (result f64 f64 f32 f64 f64 f32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)  ;; label = @1
      f64.const 0x1p+0 (;=1;)
      call 0
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      drop
      f64.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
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
    else
      f64.const 0x1p+1 (;=2;)
      f64.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f32.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const -0x1.a2d89e0481a8dp+83 (;=-1.58236e+25;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
      f64.const 0x0p+0 (;=0;)
    end
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    drop
    i64.reinterpret_f64
    global.set 0)
  (global (;0;) (mut i64) (i64.const 0))
  (global (;1;) (mut i32) (i32.const 0))
  (export "" (func 1))
  (export "__g0" (global 0)))
(assert_return (invoke $M ""))
(assert_return (get $M "__g0") (i64.const 4611686018427387904))
