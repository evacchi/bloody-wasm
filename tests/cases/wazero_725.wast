;; wazero fuzzcases 725 (internal/integration_test/fuzzcases, Test725): load8_s/load16_s out of bounds trap.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 0
    i32.load8_s
    i32.load offset=1
    unreachable)
  (func (;1;) (type 0)
    i32.const 0
    i32.load16_s
    i32.load offset=1
    unreachable)
  (memory (;0;) 10 10)
  (export "i32.load8_s" (func 0))
  (export "i32.load16_s" (func 1))
  (data (;0;) (i32.const 0) "\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff"))
(assert_trap (invoke $M "i32.load8_s") "out of bounds memory access")
(assert_trap (invoke $M "i32.load16_s") "out of bounds memory access")
