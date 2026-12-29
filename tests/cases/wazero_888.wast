;; wazero fuzzcases 888 (internal/integration_test/fuzzcases, Test888): imported funcref global initializes a local funcref global.
(module $host
  (global (export "") funcref (ref.null func))
  (memory (export "s") 0 5))
(register "host")
(module $M
  (import "host" "s" (memory (;0;) 0 5))
  (import "host" "" (global (;0;) funcref))
  (global (;1;) (mut f64) (f64.const -0x1.1ff6861000008p-652 (;=-6.01921e-197;)))
  (global (;2;) (mut funcref) (global.get 0))
  (global (;3;) (mut i32) (i32.const 1000))
  (export "\00\00\00\00\00\00\14\14\14\14\14" (memory 0))
  (export "" (global 0))
  (export "2" (global 1))
  (export "3" (global 2))
  (elem (;0;) declare externref (ref.null extern) (ref.null extern) (ref.null extern))
  (data (;0;) "\ff\ff\ff\ff"))
