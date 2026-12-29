;; wazero fuzzcases 704 (internal/integration_test/fuzzcases, Test704): module instantiates.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i32x4.bitmask
    if  ;; label = @1
      unreachable
    end
    v128.const i32x4 0x00ff00ff 0x00ff00ff 0x00ff00ff 0x00ff00ff
    i16x8.bitmask
    if  ;; label = @1
      unreachable
    end)
  (start 0))
