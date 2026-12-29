;; wazero internal/integration_test/engine/adhoc_test.go testGlobalExtend: i64.extend_i32_u of an i32 global zero-extends.
(module $M
    (global $n i32 (i32.const -1))
    (func $extend (export "extend") (result i64)
        global.get $n
        i64.extend_i32_u
    )
)
(assert_return (invoke "extend") (i64.const 0xffffffff))
