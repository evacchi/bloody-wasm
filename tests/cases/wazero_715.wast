;; wazero fuzzcases 715 (internal/integration_test/fuzzcases, Test715): select on a condition computed after table.size.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    i32.const 1234
    ref.null func
    ref.is_null
    table.size 0
    select)
  (table (;0;) 0 0 funcref)
  (export "select on conditional value after table.size" (func 0)))
(assert_return (invoke $M "select on conditional value after table.size") (i32.const 1))
