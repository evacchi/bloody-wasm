;; wazero fuzzcases 719 (internal/integration_test/fuzzcases, Test719): unreachable reached.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    (local v128)
    v128.const i32x4 0x00000001 0x00000000 0x00000002 0x00000000
    i64x2.all_true
    i32.eqz
    br_if 0 (;@0;)
    unreachable)
  (export "require unreachable" (func 0)))
(assert_trap (invoke $M "require unreachable") "unreachable")
