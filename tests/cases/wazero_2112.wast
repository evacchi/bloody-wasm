;; wazero fuzzcases 2112 (Test2112): unknown 0xfc 0x30 opcode (malformed).
(assert_malformed (module binary "\00\61\73\6d\01\00\00\00\01\05\01\60\01\7e\00\02\01\00\03\02\01\00\04\04\01\70\00\00\0a\06\01\04\00\fc\30\0b") "illegal opcode")
