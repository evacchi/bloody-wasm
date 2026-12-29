;; wazero internal/integration_test/engine/i32_upper_bits_test.go TestI32UpperBits: i32 ops ignore upper bits of their operands; dirty bits come from i32.wrap_i64.
(module $M
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (func (;0;) (type 0) (param i32) (result i32)
    local.get 0
    i32.eqz)
  (func (;1;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.eq)
  (func (;2;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.ne)
  (func (;3;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.lt_u)
  (func (;4;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.gt_u)
  (func (;5;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.le_u)
  (func (;6;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.ge_u)
  (func (;7;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.lt_s)
  (func (;8;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.gt_s)
  (func (;9;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.le_s)
  (func (;10;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.ge_s)
  (func (;11;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.div_u)
  (func (;12;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.div_s)
  (func (;13;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.rem_u)
  (func (;14;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.rem_s)
  (func (;15;) (type 0) (param i32) (result i32)
    local.get 0
    i32.load)
  (func (;16;) (type 1) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i32.store
    local.get 0
    i32.load)
  (memory (;0;) 1)
  (export "memory" (memory 0))
  (export "i32_eqz" (func 0))
  (export "i32_eq" (func 1))
  (export "i32_ne" (func 2))
  (export "i32_lt_u" (func 3))
  (export "i32_gt_u" (func 4))
  (export "i32_le_u" (func 5))
  (export "i32_ge_u" (func 6))
  (export "i32_lt_s" (func 7))
  (export "i32_gt_s" (func 8))
  (export "i32_le_s" (func 9))
  (export "i32_ge_s" (func 10))
  (export "i32_div_u" (func 11))
  (export "i32_div_s" (func 12))
  (export "i32_rem_u" (func 13))
  (export "i32_rem_s" (func 14))
  (export "i32_load" (func 15))
  (export "i32_store_load" (func 16)))
(register "M" $M)
(module $dirty
  (import "M" "i32_div_s" (func $i32_div_s (param i32 i32) (result i32)))
  (import "M" "i32_div_u" (func $i32_div_u (param i32 i32) (result i32)))
  (import "M" "i32_eq" (func $i32_eq (param i32 i32) (result i32)))
  (import "M" "i32_eqz" (func $i32_eqz (param i32) (result i32)))
  (import "M" "i32_ge_s" (func $i32_ge_s (param i32 i32) (result i32)))
  (import "M" "i32_ge_u" (func $i32_ge_u (param i32 i32) (result i32)))
  (import "M" "i32_gt_s" (func $i32_gt_s (param i32 i32) (result i32)))
  (import "M" "i32_gt_u" (func $i32_gt_u (param i32 i32) (result i32)))
  (import "M" "i32_le_s" (func $i32_le_s (param i32 i32) (result i32)))
  (import "M" "i32_le_u" (func $i32_le_u (param i32 i32) (result i32)))
  (import "M" "i32_load" (func $i32_load (param i32) (result i32)))
  (import "M" "i32_lt_s" (func $i32_lt_s (param i32 i32) (result i32)))
  (import "M" "i32_lt_u" (func $i32_lt_u (param i32 i32) (result i32)))
  (import "M" "i32_ne" (func $i32_ne (param i32 i32) (result i32)))
  (import "M" "i32_rem_s" (func $i32_rem_s (param i32 i32) (result i32)))
  (import "M" "i32_rem_u" (func $i32_rem_u (param i32 i32) (result i32)))
  (import "M" "i32_store_load" (func $i32_store_load (param i32 i32) (result i32)))
  (func (export "i32_div_s") (param i64 i64) (result i32) (call $i32_div_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_div_u") (param i64 i64) (result i32) (call $i32_div_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_eq") (param i64 i64) (result i32) (call $i32_eq (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_eqz") (param i64) (result i32) (call $i32_eqz (i32.wrap_i64 (local.get 0))))
  (func (export "i32_ge_s") (param i64 i64) (result i32) (call $i32_ge_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_ge_u") (param i64 i64) (result i32) (call $i32_ge_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_gt_s") (param i64 i64) (result i32) (call $i32_gt_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_gt_u") (param i64 i64) (result i32) (call $i32_gt_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_le_s") (param i64 i64) (result i32) (call $i32_le_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_le_u") (param i64 i64) (result i32) (call $i32_le_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_load") (param i64) (result i32) (call $i32_load (i32.wrap_i64 (local.get 0))))
  (func (export "i32_lt_s") (param i64 i64) (result i32) (call $i32_lt_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_lt_u") (param i64 i64) (result i32) (call $i32_lt_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_ne") (param i64 i64) (result i32) (call $i32_ne (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_rem_s") (param i64 i64) (result i32) (call $i32_rem_s (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_rem_u") (param i64 i64) (result i32) (call $i32_rem_u (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1))))
  (func (export "i32_store_load") (param i64 i64) (result i32) (call $i32_store_load (i32.wrap_i64 (local.get 0)) (i32.wrap_i64 (local.get 1)))))
(assert_return (invoke $dirty "i32_eqz" (i64.const 0x0)) (i32.const 1))
(assert_return (invoke $dirty "i32_eqz" (i64.const 0x2a)) (i32.const 0))
(assert_return (invoke $dirty "i32_eqz" (i64.const 0xdeadbeef00000000)) (i32.const 1))
(assert_return (invoke $dirty "i32_eqz" (i64.const 0xdeadbeef00000001)) (i32.const 0))
(assert_return (invoke $dirty "i32_ne" (i64.const 0xdeadbeef00000005) (i64.const 0xcafebabe00000005)) (i32.const 0))
(assert_return (invoke $dirty "i32_ne" (i64.const 0xdeadbeef00000005) (i64.const 0xdeadbeef00000006)) (i32.const 1))
(assert_return (invoke $dirty "i32_ne" (i64.const 0x5) (i64.const 0x5)) (i32.const 0))
(assert_return (invoke $dirty "i32_eq" (i64.const 0xdeadbeef00000005) (i64.const 0xcafebabe00000005)) (i32.const 1))
(assert_return (invoke $dirty "i32_lt_u" (i64.const 0xdeadbeef00000005) (i64.const 0xa)) (i32.const 1))
(assert_return (invoke $dirty "i32_lt_u" (i64.const 0x5) (i64.const 0xcafebabe0000000a)) (i32.const 1))
(assert_return (invoke $dirty "i32_lt_u" (i64.const 0xdeadbeef00000005) (i64.const 0xcafebabe0000000a)) (i32.const 1))
(assert_return (invoke $dirty "i32_lt_u" (i64.const 0xdeadbeef0000000a) (i64.const 0x5)) (i32.const 0))
(assert_return (invoke $dirty "i32_gt_u" (i64.const 0xdeadbeef0000000a) (i64.const 0x5)) (i32.const 1))
(assert_return (invoke $dirty "i32_gt_u" (i64.const 0xdeadbeef00000005) (i64.const 0xa)) (i32.const 0))
(assert_return (invoke $dirty "i32_le_u" (i64.const 0xdeadbeef00000005) (i64.const 0xa)) (i32.const 1))
(assert_return (invoke $dirty "i32_le_u" (i64.const 0xdeadbeef0000000a) (i64.const 0xa)) (i32.const 1))
(assert_return (invoke $dirty "i32_le_u" (i64.const 0xdeadbeef0000000b) (i64.const 0xa)) (i32.const 0))
(assert_return (invoke $dirty "i32_ge_u" (i64.const 0xdeadbeef0000000a) (i64.const 0x5)) (i32.const 1))
(assert_return (invoke $dirty "i32_ge_u" (i64.const 0xdeadbeef0000000a) (i64.const 0xa)) (i32.const 1))
(assert_return (invoke $dirty "i32_ge_u" (i64.const 0xdeadbeef00000005) (i64.const 0xa)) (i32.const 0))
(assert_return (invoke $dirty "i32_lt_s" (i64.const 0xdeadbeeffffffffb) (i64.const 0x1)) (i32.const 1))
(assert_return (invoke $dirty "i32_gt_s" (i64.const 0xdeadbeef00000001) (i64.const 0xfffffffb)) (i32.const 1))
(assert_return (invoke $dirty "i32_le_s" (i64.const 0xdeadbeeffffffffb) (i64.const 0xfffffffb)) (i32.const 1))
(assert_return (invoke $dirty "i32_ge_s" (i64.const 0xdeadbeeffffffffb) (i64.const 0xfffffffb)) (i32.const 1))
(assert_return (invoke $dirty "i32_div_u" (i64.const 0xa) (i64.const 0x3)) (i32.const 3))
(assert_trap (invoke $dirty "i32_div_u" (i64.const 0xa) (i64.const 0xdeadbeef00000000)) "integer divide by zero")
(assert_return (invoke $dirty "i32_div_u" (i64.const 0xdeadbeef0000000a) (i64.const 0xcafebabe00000003)) (i32.const 3))
(assert_trap (invoke $dirty "i32_div_s" (i64.const 0xa) (i64.const 0xdeadbeef00000000)) "integer divide by zero")
(assert_return (invoke $dirty "i32_rem_u" (i64.const 0xa) (i64.const 0x3)) (i32.const 1))
(assert_trap (invoke $dirty "i32_rem_u" (i64.const 0xa) (i64.const 0xdeadbeef00000000)) "integer divide by zero")
(assert_trap (invoke $dirty "i32_rem_s" (i64.const 0xa) (i64.const 0xdeadbeef00000000)) "integer divide by zero")
(assert_return (invoke $dirty "i32_load" (i64.const 0xdeadbeef00000000)) (i32.const 0))
(assert_return (invoke $dirty "i32_load" (i64.const 0xdeadbeef00000064)) (i32.const 0))
(assert_return (invoke $dirty "i32_store_load" (i64.const 0xdeadbeef000000c8) (i64.const 0x12345678)) (i32.const 305419896))
