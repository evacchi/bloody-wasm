;; wazero fuzzcases 1777 (internal/integration_test/fuzzcases, Test1777): br_table with multiple args across phi elimination.
(module $M
  (type (;0;) (func (result f64 f64)))
  (func (;0;) (type 0) (result f64 f64)
    block (result f64 f64)  ;; label = @1
      global.get 0
      block (result f64 f64)  ;; label = @2
        global.get 0
        f64.const 0x1.1f7ced916872bp+0 (;=1.123;)
        i32.const 2
        br_table 0 (;@2;) 1 (;@1;) 2 (;@0;) 2 (;@0;)
      end
      drop
    end)
  (memory (;0;) 0 2)
  (global (;0;) (mut f64) (f64.const -nan:0xf94ffffffffff (;=nan;)))
  (export "" (func 0))
  (export "1" (memory 0)))
(assert_return (invoke $M "") (f64.const -nan:0xf94ffffffffff) (f64.const 0x1.1f7ced916872bp+0))
