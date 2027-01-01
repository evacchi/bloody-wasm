;; Tail calls take no stack: each loop makes more than any stack holds.

;; Two instances with their own memories take turns through a shared table.
;; Native code can't jump from one to the other.
(module $even
  (type $step (func (param i32 i64) (result i64)))
  (memory 1)
  (data (i32.const 0) "\07")
  (table (export "table") 2 funcref)
  (elem (i32.const 0) $even)
  (func $even (export "even") (type $step)
    (if (i32.eqz (local.get 0))
      (then (return (i64.add (local.get 1) (i64.load8_u (i32.const 0))))))
    (return_call_indirect (type $step)
      (i32.sub (local.get 0) (i32.const 1))
      (i64.add (local.get 1) (i64.const 1))
      (i32.const 1)))

  ;; As `even`, from a frame that is not the first.
  (func (export "nested") (param i32) (result i64)
    (i64.add (call $even (local.get 0) (i64.const 0)) (i64.const 1000)))
)
(register "even" $even)

(module $odd
  (type $step (func (param i32 i64) (result i64)))
  (import "even" "table" (table 2 funcref))
  (memory 1)
  (data (i32.const 0) "\09")
  (elem (i32.const 1) $odd)
  (func $odd (export "odd") (type $step)
    (if (i32.eqz (local.get 0))
      (then (return (i64.add (local.get 1) (i64.load8_u (i32.const 0))))))
    (return_call_indirect (type $step)
      (i32.sub (local.get 0) (i32.const 1))
      (i64.add (local.get 1) (i64.const 1))
      (i32.const 0)))
)

(assert_return (invoke $even "even" (i32.const 300000) (i64.const 0)) (i64.const 300007))
(assert_return (invoke $even "even" (i32.const 300001) (i64.const 0)) (i64.const 300010))
(assert_return (invoke $odd "odd" (i32.const 300001) (i64.const 0)) (i64.const 300008))
(assert_return (invoke $even "nested" (i32.const 300001)) (i64.const 301010))

;; Within an instance: signatures of other shapes, arguments that swap
;; places, a v128, locals the callee must find zeroed, a host callee.
(module
  (import "spectest" "print_i32" (func $print (param i32)))
  (func $swap (export "swap") (param i32 i64 f64) (result i64)
    (if (i32.eqz (local.get 0))
      (then (return (i64.sub (local.get 1) (i64.trunc_f64_s (local.get 2))))))
    (return_call $swap
      (i32.sub (local.get 0) (i32.const 1))
      (i64.trunc_f64_s (local.get 2))
      (f64.convert_i64_s (local.get 1))))

  (func $wide (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128) (result i32)
    (local i32)
    (if (local.get 13) (then (unreachable)))
    (local.set 13 (i32.const 1))
    (if (i32.eqz (local.get 0))
      (then (return (i32.add (local.get 11) (i32x4.extract_lane 2 (local.get 12))))))
    (return_call $narrow
      (i32.sub (local.get 0) (i32.const 1))
      (i32x4.add (local.get 12) (v128.const i32x4 1 1 1 1))))
  (func $narrow (export "narrow") (param i32 v128) (result i32)
    (return_call $wide
      (local.get 0) (i32.const 1) (i32.const 2) (i32.const 3) (i32.const 4)
      (i32.const 5) (i32.const 6) (i32.const 7) (i32.const 8) (i32.const 9)
      (i32.const 10) (i32.const 11) (local.get 1)))
  (func (export "widths") (param i32) (result i32)
    (return_call $narrow (local.get 0) (v128.const i32x4 0 0 5 0)))

  (func (export "host") (param i32) (return_call $print (local.get 0)))
  (func $loop (export "deep") (param i32) (result i32)
    (i32.add (i32.const 1) (call $last (local.get 0))))
  (func $last (param i32) (result i32)
    (if (i32.eqz (local.get 0)) (then (return (i32.const 0))))
    (return_call $loop (i32.sub (local.get 0) (i32.const 1))))
)
(assert_return (invoke "swap" (i32.const 1000000) (i64.const 5) (f64.const 3)) (i64.const 2))
(assert_return (invoke "swap" (i32.const 1000001) (i64.const 5) (f64.const 3)) (i64.const -2))
(assert_return (invoke "widths" (i32.const 300000)) (i32.const 300016))
(assert_return (invoke "host" (i32.const 1)))
(assert_return (invoke "deep" (i32.const 1000)) (i32.const 1001))
