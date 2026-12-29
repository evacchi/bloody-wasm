;; wazero fuzzcases 716 (internal/integration_test/fuzzcases, Test716): select on ref.func.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    i32.const 123
    ref.null func
    ref.is_null
    ref.func 0
    ref.is_null
    select)
  (export "select on ref.func" (func 0)))
(assert_return (invoke $M "select on ref.func") (i32.const 1))
