;; A host call with two i64 params: bench.add(acc, i) -> acc + i.
;; Like `id`, with more argument traffic across the exit.
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))
  (import "bench" "add" (func $add (param i64 i64) (result i64)))

  (func (export "_start")
    (local $i i64)
    (local $acc i64)
    (call $start)
    (loop $next
      (local.set $acc (call $add (local.get $acc) (local.get $i)))
      (br_if $next (i64.lt_u (local.tee $i (i64.add (local.get $i) (i64.const 1))) (i64.const 1000000))))
    (call $end)

    (if (i64.ne (local.get $acc) (i64.const 499999500000)) (then unreachable))))
