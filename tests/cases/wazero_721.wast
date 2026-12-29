;; wazero fuzzcases 721 (internal/integration_test/fuzzcases, Test721): conditional before elem.drop.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    ref.null func
    ref.is_null
    elem.drop 0)
  (export "conditional before elem.drop" (func 0))
  (elem (;0;) func))
(assert_return (invoke $M "conditional before elem.drop") (i32.const 1))
