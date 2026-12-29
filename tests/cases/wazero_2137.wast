;; wazero fuzzcases 2137 (internal/integration_test/fuzzcases, Test2137): differential: exports, mutable globals, memory.
(module binary "\00\61\73\6d\01\00\00\00\06\06\01\6f\00\d0\6f\0b\07\04\01\00\03\00")
(register "\00\00\00\00\00")
(module $M
  (import "\00\00\00\00\00" "" (global (;0;) externref))
  (elem (;0;) externref (global.get 0)))
