;; call_indirect alternating between a host import and a Wasm function,
;; both i -> i: the table path into a host function, and back.
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))
  (import "bench" "id" (func $id (param i32) (result i32)))

  (type $unary (func (param i32) (result i32)))
  (table 2 funcref)
  (elem (i32.const 0) $id $same)

  (func $same (param i32) (result i32) (local.get 0))

  (func (export "_start")
    (local $i i32)
    (local $acc i64)
    (call $start)
    (loop $next
      (local.set $acc (i64.add (local.get $acc)
        (i64.extend_i32_u (call_indirect (type $unary) (local.get $i) (i32.and (local.get $i) (i32.const 1))))))
      (br_if $next (i32.lt_u (local.tee $i (i32.add (local.get $i) (i32.const 1))) (i32.const 1000000))))
    (call $end)

    (if (i64.ne (local.get $acc) (i64.const 499999500000)) (then unreachable))))
