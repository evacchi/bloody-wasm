;; wazero fuzzcases 2260 (internal/integration_test/fuzzcases, Test2260): differential: exports and mutable globals.
(module $M
  (type (;0;) (func (param f64)))
  (func (;0;) (type 0) (param f64)
    (local v128 v128 v128)
    v128.const i32x4 0x8a8a8aff 0x8a8a8aaa 0xff458a8a 0x8affffff
    f32x4.ceil
    global.set 0
    global.get 0
    v128.const i32x4 0x8a8a8aff 0x8a8a8aaa 0xff458a8a 0x8affffff
    f32x4.ceil
    global.set 1
    global.get 1
    i16x8.q15mulr_sat_s
    global.set 2)
  (global (;0;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (global (;1;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (global (;2;) (mut v128) (v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000))
  (global (;3;) (mut i32) (i32.const 0))
  (export "" (func 0))
  (export "__g0" (global 0))
  (export "__g1" (global 1))
  (export "__g2" (global 2)))
(assert_return (invoke $M "" (f64.const 0x0.0p+0)))
(assert_return (get $M "__g0") (v128.const i64x2 9223372039002259456 9223372041137523338))
(assert_return (get $M "__g1") (v128.const i64x2 9223372039002259456 9223372041137523338))
(assert_return (get $M "__g2") (v128.const i64x2 9223090564025483264 9223090561878158282))
