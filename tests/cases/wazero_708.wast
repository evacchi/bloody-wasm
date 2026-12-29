;; wazero fuzzcases 708 (internal/integration_test/fuzzcases, Test708): out-of-bounds active data segment traps at instantiation.
(assert_trap (module
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const -1
    i32.const 2
    i32.shr_s
    i32.load offset=4
    drop)
  (memory (;0;) 1)
  (start 0)) "out of bounds memory access")
