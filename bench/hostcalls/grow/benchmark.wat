;; memory.grow by one page at a time, storing into each new page right
;; after: every grow moves or extends the memory native code reads.
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))

  (memory 1)

  (func (export "_start")
    (local $page i32)
    (local $acc i64)
    (call $start)
    (loop $next
      (local.set $page (memory.grow (i32.const 1)))
      (if (i32.lt_s (local.get $page) (i32.const 0)) (then unreachable))
      (i64.store (i32.shl (local.get $page) (i32.const 16)) (i64.extend_i32_u (local.get $page)))
      (br_if $next (i32.lt_u (local.get $page) (i32.const 1024))))
    (call $end)

    ;; Pages 1..1024 each hold their number: sum 1024 * 1025 / 2.
    (local.set $page (i32.const 1))
    (loop $sum
      (local.set $acc (i64.add (local.get $acc) (i64.load (i32.shl (local.get $page) (i32.const 16)))))
      (br_if $sum (i32.le_u (local.tee $page (i32.add (local.get $page) (i32.const 1))) (i32.const 1024))))
    (if (i64.ne (local.get $acc) (i64.const 524800)) (then unreachable))))
