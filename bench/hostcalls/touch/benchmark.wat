;; The host writes guest memory: bench.touch(at) increments mem[at].
;; Measures host-side memory access on top of the call.
(module
  (import "bench" "start" (func $start))
  (import "bench" "end" (func $end))
  (import "bench" "touch" (func $touch (param i32)))

  (memory 1)

  (func (export "_start")
    (local $i i32)
    (call $start)
    (loop $next
      (call $touch (i32.and (local.get $i) (i32.const 255)))
      (br_if $next (i32.lt_u (local.tee $i (i32.add (local.get $i) (i32.const 1))) (i32.const 1000000))))
    (call $end)

    ;; Each of the 256 bytes was touched 1000000 / 256 = 3906 times,
    ;; the first 64 once more: 3906 mod 256 = 66, 3907 mod 256 = 67.
    (if (i32.ne (i32.load8_u (i32.const 0)) (i32.const 67)) (then unreachable))
    (if (i32.ne (i32.load8_u (i32.const 255)) (i32.const 66)) (then unreachable))))
