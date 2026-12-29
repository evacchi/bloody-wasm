;; wazero internal/integration_test/engine/adhoc_test.go testImportedMutableGlobalUpdate: a mutable global set through its importer and re-export.
(module $imported (global (export "g") (mut i32) (i32.const 1)))
(register "imported" $imported)
(module $main
  (import "imported" "g" (global (mut i32)))
  (func (export "") (result i32) (global.get 0) (global.set 0 (i32.const 2)))
  (export "g" (global 0)))
(assert_return (invoke $main "") (i32.const 1))
(assert_return (get $imported "g") (i32.const 2))
(assert_return (get $main "g") (i32.const 2))
