;; wazero fuzzcases 718 (internal/integration_test/fuzzcases, Test718): v128.load_zero at the end of memory.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    i32.const 0
    v128.load64_zero offset=65528
    i32.const 0
    v128.load32_zero offset=65532
    drop
    drop)
  (memory (;0;) 1 1)
  (export "v128.load_zero on the ceil" (func 0)))
(assert_return (invoke $M "v128.load_zero on the ceil"))
