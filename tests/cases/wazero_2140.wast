;; wazero fuzzcases 2140 (internal/integration_test/fuzzcases, Test2140): differential: exports, mutable globals, memory.
(module binary "\00\61\73\6d\01\00\00\00\06\06\01\70\00\d0\70\0b\07\04\01\00\03\00")
(register "hh")
(module $M
  (import "hh" "" (global (;0;) funcref))
  (elem (;0;) funcref (ref.null func) (ref.null func) (ref.null func) (global.get 0) (ref.null func)))
