;; wazero fuzzcases 1802 (internal/integration_test/fuzzcases, Test1802): load32_splat offset with nonzero stack value.
(module $M
  (type (;0;) (func))
  (func (;0;) (type 0)
    (local i32)
    loop  ;; label = @1
      loop  ;; label = @2
        global.get 0
        i32.eqz
        if  ;; label = @3
          unreachable
        end
        global.get 0
        i32.const 1
        i32.sub
        global.set 0
        block  ;; label = @3
          i32.const 0
          v128.load32_splat offset=32768
          i32x4.extract_lane 2
          i64.load offset=32884
          br 2 (;@1;)
        end
      end
    end)
  (memory (;0;) 1 6)
  (global (;0;) (mut i32) (i32.const 1000))
  (export "" (func 0))
  (data (;0;) (i32.const 0) "\8b\8b\8b\8b\8b\96"))
(assert_trap (invoke $M "") "unreachable")
