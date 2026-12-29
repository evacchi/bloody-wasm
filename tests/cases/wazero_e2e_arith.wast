;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E, testcases/testcases.go): integer and float arithmetic, division traps, bit counts, min/max, compares.

;; add_sub_return
(module $add_sub_return
  (type (;0;) (func (result i32 i32 i64 i64)))
  (func (;0;) (type 0) (result i32 i32 i64 i64)
    i32.const 4
    i32.const 5
    i32.add
    i32.const 6
    i32.sub
    i32.const 3
    i32.const 268435455
    i32.add
    i32.const 268435455
    i32.sub
    i64.const 4
    i64.const 5
    i64.add
    i64.const 6
    i64.sub
    i64.const 3
    i64.const 34359738367
    i64.add
    i64.const 34359738367
    i64.sub)
  (export "f" (func 0)))
(assert_return (invoke $add_sub_return "f") (i32.const 3) (i32.const 3) (i64.const 3) (i64.const 3))

;; arithm_return
(module $arithm_return
  (type (;0;) (func (param i32 i32 i32 i64 i64 i64) (result i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)))
  (func (;0;) (type 0) (param i32 i32 i32 i64 i64 i64) (result i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    local.get 0
    local.get 1
    i32.mul
    local.get 0
    local.get 1
    i32.and
    local.get 0
    local.get 1
    i32.or
    local.get 0
    local.get 1
    i32.xor
    local.get 0
    local.get 1
    i32.shl
    local.get 0
    local.get 2
    i32.shr_s
    local.get 0
    local.get 1
    i32.shr_u
    local.get 0
    local.get 1
    i32.rotr
    i32.const 10
    local.get 0
    i32.rotl
    local.get 3
    local.get 4
    i64.mul
    local.get 3
    local.get 4
    i64.and
    local.get 3
    local.get 4
    i64.or
    local.get 3
    local.get 4
    i64.xor
    local.get 3
    local.get 4
    i64.shl
    local.get 5
    local.get 4
    i64.shr_s
    local.get 3
    local.get 4
    i64.shr_u
    local.get 3
    local.get 4
    i64.rotr
    i64.const 10
    local.get 3
    i64.rotl)
  (export "f" (func 0)))
(assert_return (invoke $arithm_return "f" (i32.const 21) (i32.const 10) (i32.const 240) (i64.const 21) (i64.const 10) (i64.const 240)) (i32.const 210) (i32.const 0) (i32.const 31) (i32.const 31) (i32.const 21504) (i32.const 0) (i32.const 0) (i32.const 88080384) (i32.const 20971520) (i64.const 210) (i64.const 0) (i64.const 31) (i64.const 31) (i64.const 21504) (i64.const 0) (i64.const 0) (i64.const 378302368699121664) (i64.const 20971520))

;; divrem_unsigned_return
(module $divrem_unsigned_return
  (type (;0;) (func (param i32 i32 i32 i32) (result i32 i32)))
  (func (;0;) (type 0) (param i32 i32 i32 i32) (result i32 i32)
    local.get 0
    local.get 1
    i32.div_u
    local.get 2
    local.get 3
    i32.rem_u)
  (export "f" (func 0)))
(assert_return (invoke $divrem_unsigned_return "f" (i32.const 21) (i32.const 10) (i32.const 21) (i32.const 10)) (i32.const 2) (i32.const 1))
(assert_trap (invoke $divrem_unsigned_return "f" (i32.const 21) (i32.const 0) (i32.const 1) (i32.const 1)) "integer divide by zero")
(assert_trap (invoke $divrem_unsigned_return "f" (i32.const 1) (i32.const 1) (i32.const 21) (i32.const 0)) "integer divide by zero")
(assert_return (invoke $divrem_unsigned_return "f" (i32.const 2147483648) (i32.const 4294967295) (i32.const 1) (i32.const 1)) (i32.const 0) (i32.const 0))
(assert_return (invoke $divrem_unsigned_return "f" (i32.const 1) (i32.const 1) (i32.const 2147483648) (i32.const 4294967295)) (i32.const 1) (i32.const 2147483648))

;; divrem_unsigned_return
(module $divrem_unsigned_return_1
  (type (;0;) (func (param i64 i64 i64 i64) (result i64 i64)))
  (func (;0;) (type 0) (param i64 i64 i64 i64) (result i64 i64)
    local.get 0
    local.get 1
    i64.div_u
    local.get 2
    local.get 3
    i64.rem_u)
  (export "f" (func 0)))
(assert_return (invoke $divrem_unsigned_return_1 "f" (i64.const 21) (i64.const 10) (i64.const 21) (i64.const 10)) (i64.const 2) (i64.const 1))
(assert_trap (invoke $divrem_unsigned_return_1 "f" (i64.const 21) (i64.const 0) (i64.const 1) (i64.const 1)) "integer divide by zero")
(assert_trap (invoke $divrem_unsigned_return_1 "f" (i64.const 1) (i64.const 1) (i64.const 21) (i64.const 0)) "integer divide by zero")
(assert_return (invoke $divrem_unsigned_return_1 "f" (i64.const 2147483648) (i64.const 4294967295) (i64.const 1) (i64.const 1)) (i64.const 0) (i64.const 0))
(assert_return (invoke $divrem_unsigned_return_1 "f" (i64.const 1) (i64.const 1) (i64.const 2147483648) (i64.const 4294967295)) (i64.const 1) (i64.const 2147483648))

;; divrem_signed_return32
(module $divrem_signed_return32
  (type (;0;) (func (param i32 i32 i32 i32) (result i32 i32)))
  (func (;0;) (type 0) (param i32 i32 i32 i32) (result i32 i32)
    local.get 0
    local.get 1
    i32.div_s
    local.get 2
    local.get 3
    i32.rem_s)
  (export "f" (func 0)))
(assert_return (invoke $divrem_signed_return32 "f" (i32.const 21) (i32.const 10) (i32.const 21) (i32.const 10)) (i32.const 2) (i32.const 1))
(assert_trap (invoke $divrem_signed_return32 "f" (i32.const 21) (i32.const 0) (i32.const 1) (i32.const 1)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return32 "f" (i32.const 1) (i32.const 1) (i32.const 21) (i32.const 0)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return32 "f" (i32.const 2147483648) (i32.const 4294967295) (i32.const 1) (i32.const 1)) "integer overflow")
(assert_return (invoke $divrem_signed_return32 "f" (i32.const 1) (i32.const 1) (i32.const 2147483648) (i32.const 4294967295)) (i32.const 1) (i32.const 0))

;; divrem_signed_return32 inverted rem div order
(module $divrem_signed_return32_inverted_rem_div_order
  (type (;0;) (func (param i32 i32 i32 i32) (result i32 i32)))
  (func (;0;) (type 0) (param i32 i32 i32 i32) (result i32 i32)
    local.get 2
    local.get 3
    i32.rem_s
    local.get 0
    local.get 1
    i32.div_s)
  (export "f" (func 0)))
(assert_trap (invoke $divrem_signed_return32_inverted_rem_div_order "f" (i32.const 21) (i32.const 0) (i32.const 1) (i32.const 1)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return32_inverted_rem_div_order "f" (i32.const 1) (i32.const 1) (i32.const 21) (i32.const 0)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return32_inverted_rem_div_order "f" (i32.const 2147483648) (i32.const 4294967295) (i32.const 1) (i32.const 1)) "integer overflow")
(assert_return (invoke $divrem_signed_return32_inverted_rem_div_order "f" (i32.const 1) (i32.const 1) (i32.const 2147483648) (i32.const 4294967295)) (i32.const 0) (i32.const 1))

;; divrem_signed_return64
(module $divrem_signed_return64
  (type (;0;) (func (param i64 i64 i64 i64) (result i64 i64)))
  (func (;0;) (type 0) (param i64 i64 i64 i64) (result i64 i64)
    local.get 0
    local.get 1
    i64.div_s
    local.get 2
    local.get 3
    i64.rem_s)
  (export "f" (func 0)))
(assert_return (invoke $divrem_signed_return64 "f" (i64.const 21) (i64.const 10) (i64.const 21) (i64.const 10)) (i64.const 2) (i64.const 1))
(assert_trap (invoke $divrem_signed_return64 "f" (i64.const 21) (i64.const 0) (i64.const 1) (i64.const 1)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return64 "f" (i64.const 1) (i64.const 1) (i64.const 21) (i64.const 0)) "integer divide by zero")
(assert_trap (invoke $divrem_signed_return64 "f" (i64.const 9223372036854775808) (i64.const 18446744073709551615) (i64.const 1) (i64.const 1)) "integer overflow")

;; integer bit counts
(module $integer_bit_counts
  (type (;0;) (func (param i32 i64) (result i32 i32 i32 i64 i64 i64)))
  (func (;0;) (type 0) (param i32 i64) (result i32 i32 i32 i64 i64 i64)
    local.get 0
    i32.clz
    local.get 0
    i32.ctz
    local.get 0
    i32.popcnt
    local.get 1
    i64.clz
    local.get 1
    i64.ctz
    local.get 1
    i64.popcnt)
  (export "f" (func 0)))
(assert_return (invoke $integer_bit_counts "f" (i32.const 10) (i64.const 100)) (i32.const 28) (i32.const 1) (i32.const 2) (i64.const 57) (i64.const 2) (i64.const 3))

;; float_arithm
(module $float_arithm
  (type (;0;) (func (param f64 f64 f64 f32 f32 f32) (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)))
  (func (;0;) (type 0) (param f64 f64 f64 f32 f32 f32) (result f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    local.get 0
    f64.neg
    local.get 0
    f64.neg
    f64.abs
    local.get 0
    f64.sqrt
    local.get 0
    local.get 1
    f64.add
    local.get 0
    local.get 1
    f64.sub
    local.get 0
    local.get 1
    f64.mul
    local.get 0
    local.get 1
    f64.div
    local.get 2
    f64.nearest
    local.get 2
    f64.floor
    local.get 2
    f64.ceil
    local.get 2
    f64.trunc
    local.get 0
    local.get 1
    f64.neg
    f64.copysign
    local.get 3
    f32.neg
    local.get 3
    f32.neg
    f32.abs
    local.get 3
    f32.sqrt
    local.get 3
    local.get 4
    f32.add
    local.get 3
    local.get 4
    f32.sub
    local.get 3
    local.get 4
    f32.mul
    local.get 3
    local.get 4
    f32.div
    local.get 5
    f32.nearest
    local.get 5
    f32.floor
    local.get 5
    f32.ceil
    local.get 5
    f32.trunc
    local.get 3
    local.get 4
    f32.neg
    f32.copysign)
  (export "f" (func 0)))
(assert_return (invoke $float_arithm "f" (f64.const 0x1.9000000000000p+4) (f64.const 0x1.4000000000000p+2) (f64.const 0x1.6666666666666p+0) (f32.const 0x1.9000000000000p+4) (f32.const 0x1.4000000000000p+2) (f32.const 0x1.6666660000000p+0)) (f64.const -0x1.9000000000000p+4) (f64.const 0x1.9000000000000p+4) (f64.const 0x1.4000000000000p+2) (f64.const 0x1.e000000000000p+4) (f64.const 0x1.4000000000000p+4) (f64.const 0x1.f400000000000p+6) (f64.const 0x1.4000000000000p+2) (f64.const 0x1.0000000000000p+0) (f64.const 0x1.0000000000000p+0) (f64.const 0x1.0000000000000p+1) (f64.const 0x1.0000000000000p+0) (f64.const -0x1.9000000000000p+4) (f32.const -0x1.9000000000000p+4) (f32.const 0x1.9000000000000p+4) (f32.const 0x1.4000000000000p+2) (f32.const 0x1.e000000000000p+4) (f32.const 0x1.4000000000000p+4) (f32.const 0x1.f400000000000p+6) (f32.const 0x1.4000000000000p+2) (f32.const 0x1.0000000000000p+0) (f32.const 0x1.0000000000000p+0) (f32.const 0x1.0000000000000p+1) (f32.const 0x1.0000000000000p+0) (f32.const -0x1.9000000000000p+4))

;; min_max_float
(module $min_max_float
  (type (;0;) (func (param f64 f64 f32 f32) (result f64 f64 f32 f32)))
  (func (;0;) (type 0) (param f64 f64 f32 f32) (result f64 f64 f32 f32)
    local.get 0
    local.get 1
    f64.min
    local.get 0
    local.get 1
    f64.max
    local.get 2
    local.get 3
    f32.min
    local.get 2
    local.get 3
    f32.max)
  (export "f" (func 0)))
(assert_return (invoke $min_max_float "f" (f64.const 0x1.9000000000000p+4) (f64.const 0x1.4000000000000p+2) (f32.const 0x1.9000000000000p+4) (f32.const 0x1.4000000000000p+2)) (f64.const 0x1.4000000000000p+2) (f64.const 0x1.9000000000000p+4) (f32.const 0x1.4000000000000p+2) (f32.const 0x1.9000000000000p+4))
(assert_return (invoke $min_max_float "f" (f64.const nan:0x8000000000001) (f64.const 0x1.4000000000000p+2) (f32.const nan:0x780001) (f32.const 0x1.4000000000000p+2)) (f64.const nan:arithmetic) (f64.const nan:arithmetic) (f32.const nan:arithmetic) (f32.const nan:arithmetic))
(assert_return (invoke $min_max_float "f" (f64.const nan:0x8000000000001) (f64.const nan:0x8000000000001) (f32.const nan:0x780001) (f32.const nan:0x780001)) (f64.const nan:arithmetic) (f64.const nan:arithmetic) (f32.const nan:arithmetic) (f32.const nan:arithmetic))
(assert_return (invoke $min_max_float "f" (f64.const -0x0.0p+0) (f64.const 0x0.0p+0) (f32.const 0x0.0p+0) (f32.const -0x0.0p+0)) (f64.const -0x0.0p+0) (f64.const 0x0.0p+0) (f32.const -0x0.0p+0) (f32.const 0x0.0p+0))

;; float_le
(module $float_le
  (type (;0;) (func (param f64) (result i64 i64)))
  (func (;0;) (type 0) (param f64) (result i64 i64)
    local.get 0
    f64.const 0x1p+0 (;=1;)
    f64.le
    if  ;; label = @1
      i64.const 1
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.le
      i64.extend_i32_u
      return
    else
      i64.const 0
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.le
      i64.extend_i32_u
      return
    end
    unreachable)
  (export "f" (func 0)))
(assert_return (invoke $float_le "f" (f64.const 0x1.0000000000000p+0)) (i64.const 1) (i64.const 1))
(assert_return (invoke $float_le "f" (f64.const 0x0.0p+0)) (i64.const 1) (i64.const 1))
(assert_return (invoke $float_le "f" (f64.const 0x1.199999999999ap+0)) (i64.const 0) (i64.const 0))
(assert_return (invoke $float_le "f" (f64.const nan:0x8000000000001)) (i64.const 0) (i64.const 0))
