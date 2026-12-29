;; Host calls between global and memory traffic: what native code must
;; reload after each exit (memory base and bounds, globals).
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))
  (import "bench" "id" (func $id (param i32) (result i32)))

  (memory 1)
  (global $count (mut i64) (i64.const 0))

  (func (export "_start")
    (local $i i32)
    (local $at i32)
    (call $start)
    (loop $next
      ;; mem[at] += id(i); count += 1, at a rotating 8-byte slot
      (local.set $at (i32.shl (i32.and (local.get $i) (i32.const 1023)) (i32.const 3)))
      (i64.store (local.get $at)
        (i64.add (i64.load (local.get $at)) (i64.extend_i32_u (call $id (local.get $i)))))
      (global.set $count (i64.add (global.get $count) (i64.const 1)))
      (br_if $next (i32.lt_u (local.tee $i (i32.add (local.get $i) (i32.const 1))) (i32.const 1000000))))
    (call $end)

    (if (i64.ne (call $sum) (i64.const 499999500000)) (then unreachable))
    (if (i64.ne (global.get $count) (i64.const 1000000)) (then unreachable)))

  ;; Sum of the 1024 slots.
  (func $sum (result i64)
    (local $at i32)
    (local $acc i64)
    (loop $next
      (local.set $acc (i64.add (local.get $acc) (i64.load (local.get $at))))
      (br_if $next (i32.lt_u (local.tee $at (i32.add (local.get $at) (i32.const 8))) (i32.const 8192))))
    (local.get $acc)))
