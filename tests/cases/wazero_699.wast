;; wazero fuzzcases 699 (internal/integration_test/fuzzcases, Test699): element and data instances accessed from a nested call at start.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    call 1)
  (func (;1;) (type 0)
    elem.drop 0
    data.drop 0)
  (start 0)
  (elem (;0;) func)
  (data (;0;) "x"))
