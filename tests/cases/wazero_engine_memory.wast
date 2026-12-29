;; wazero internal/integration_test/engine/adhoc_test.go testMemOps: size, grow and bounds of a memory grown from zero pages.
(module $M
  (func $grow (param $delta i32) (result (;previous_size;) i32) local.get 0 memory.grow)
  (func $size (result (;size;) i32) memory.size)

  (memory 0)

  (export "size" (func $size))
  (export "grow" (func $grow))
  (export "memory" (memory 0))

  (func $store (param $offset i32)
	local.get 0    ;; memory offset
	i64.const 1
	i64.store
  )
  (export "store" (func $store))
)
(assert_return (invoke "size") (i32.const 0))
(assert_trap (invoke "store" (i32.const 131064)) "out of bounds memory access")
(assert_return (invoke "grow" (i32.const 1)) (i32.const 0))
(assert_trap (invoke "store" (i32.const 131064)) "out of bounds memory access")
(assert_return (invoke "size") (i32.const 1))
(assert_return (invoke "grow" (i32.const 1)) (i32.const 1))
(assert_return (invoke "size") (i32.const 2))
(assert_return (invoke "store" (i32.const 131064)))
