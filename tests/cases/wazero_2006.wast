;; wazero fuzzcases 2006 (internal/integration_test/fuzzcases, Test2006): fuzzed function runs without error.
(module $M
  (type (;0;) (func (param f64)))
  (func (;0;) (type 0) (param f64)
    i64.const -1891816918
    f64.convert_i64_u
    global.set 1
    global.get 1
    i64.trunc_f64_u
    global.set 2
    global.get 2
    f64.convert_i64_u
    global.set 3
    global.get 3
    i64.trunc_f64_u
    global.set 4)
  (global (;0;) (mut i64) (i64.const 0))
  (global (;1;) (mut f64) (f64.const 0x0p+0 (;=0;)))
  (global (;2;) (mut i64) (i64.const 0))
  (global (;3;) (mut f64) (f64.const 0x0p+0 (;=0;)))
  (global (;4;) (mut i64) (i64.const 0))
  (export "" (func 0)))
(assert_return (invoke $M "" (f64.const 0x0.0p+0)))
