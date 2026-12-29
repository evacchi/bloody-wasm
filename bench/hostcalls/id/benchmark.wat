;; A loop of the cheapest host call: bench.id(i) -> i.
;; Measures one exit, host dispatch and re-entry per iteration.
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))
  (import "bench" "id" (func $id (param i32) (result i32)))

  (func (export "_start")
    (local $i i32)
    (local $acc i64)
    (call $start)
    (loop $next
      (local.set $acc (i64.add (local.get $acc) (i64.extend_i32_u (call $id (local.get $i)))))
      (br_if $next (i32.lt_u (local.tee $i (i32.add (local.get $i) (i32.const 1))) (i32.const 1000000))))
    (call $end)

    ;; sum 0..n-1 = n(n-1)/2
    (if (i64.ne (local.get $acc) (i64.const 499999500000)) (then unreachable))))
