;; wazero fuzzcases 2017 (internal/integration_test/fuzzcases, Test2017): integer divide by zero trap.
(module $M
  (type (;0;) (func))
  (type (;1;) (func (result i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)))
  (func (;0;) (type 0)
    i64.const 1
    call 1
    i64.div_s
    i64.div_s
    unreachable)
  (func (;1;) (type 1) (result i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    i64.const -1
    i64.const 1
    i64.const 0
    i64.const 0
    i64.const 0
    i64.const 1
    i64.const 1
    i64.const 0
    i64.const 1
    i64.const 0
    i64.const 0
    i64.const 0
    i64.const -1
    i64.const 0
    i64.const 0
    i64.const 1)
  (export "" (func 0)))
(assert_trap (invoke $M "") "integer divide by zero")
