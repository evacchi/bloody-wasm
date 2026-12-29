;; wazero fuzzcases 722 (internal/integration_test/fuzzcases, Test722): conditional before data.drop.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    ref.null func
    ref.is_null
    data.drop 0)
  (export "conditional before data.drop" (func 0))
  (data (;0;) "\ff"))
(assert_return (invoke $M "conditional before data.drop") (i32.const 1))
