;; wazero fuzzcases 720 (internal/integration_test/fuzzcases, Test720): memory access after table.grow.
(module $M
  (type (;0;) (func (result i32)))
  (func (;0;) (type 0) (result i32)
    ref.null extern
    i32.const 10
    table.grow 0
    i32.load offset=396028 align=1)
  (table (;0;) 1 264 externref)
  (memory (;0;) 10 10)
  (export "access memory after table.grow" (func 0))
  (data (;0;) (i32.const 396028) "\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff\ff"))
(assert_return (invoke $M "access memory after table.grow") (i32.const 4294967295))
