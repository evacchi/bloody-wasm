;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E, testcases/testcases.go): br_table with and without args, multi-predecessor locals.

;; br_table
(module $br_table
  (type (;0;) (func (param i32) (result i32)))
  (type (;1;) (func))
  (func (;0;) (type 0) (param i32) (result i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;) 5 (;@1;) 0 (;@6;)
              end
              i32.const 11
              return
            end
            i32.const 12
            return
          end
          i32.const 13
          return
        end
        i32.const 14
        return
      end
      i32.const 15
      return
    end
    i32.const 16
    return)
  (export "f" (func 0)))
(assert_return (invoke $br_table "f" (i32.const 0)) (i32.const 11))
(assert_return (invoke $br_table "f" (i32.const 1)) (i32.const 12))
(assert_return (invoke $br_table "f" (i32.const 2)) (i32.const 13))
(assert_return (invoke $br_table "f" (i32.const 3)) (i32.const 14))
(assert_return (invoke $br_table "f" (i32.const 4)) (i32.const 15))
(assert_return (invoke $br_table "f" (i32.const 5)) (i32.const 16))
(assert_return (invoke $br_table "f" (i32.const 6)) (i32.const 11))
(assert_return (invoke $br_table "f" (i32.const 1000)) (i32.const 11))

;; br_table_with_args
(module $br_table_with_args
  (type (;0;) (func (param i32 i32) (result i32)))
  (type (;1;) (func (result i32)))
  (func (;0;) (type 0) (param i32 i32) (result i32)
    block (result i32)  ;; label = @1
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          block (result i32)  ;; label = @4
            block (result i32)  ;; label = @5
              block (result i32)  ;; label = @6
                local.get 1
                local.get 0
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 4 (;@2;) 5 (;@1;) 0 (;@6;)
              end
              i32.const 11
              i32.add
              return
            end
            i32.const 12
            i32.add
            return
          end
          i32.const 13
          i32.add
          return
        end
        i32.const 14
        i32.add
        return
      end
      i32.const 15
      i32.add
      return
    end
    i32.const 16
    i32.add
    return
    unreachable)
  (export "f" (func 0)))
(assert_return (invoke $br_table_with_args "f" (i32.const 0) (i32.const 100)) (i32.const 111))
(assert_return (invoke $br_table_with_args "f" (i32.const 1) (i32.const 100)) (i32.const 112))
(assert_return (invoke $br_table_with_args "f" (i32.const 2) (i32.const 100)) (i32.const 113))
(assert_return (invoke $br_table_with_args "f" (i32.const 3) (i32.const 100)) (i32.const 114))
(assert_return (invoke $br_table_with_args "f" (i32.const 4) (i32.const 100)) (i32.const 115))
(assert_return (invoke $br_table_with_args "f" (i32.const 5) (i32.const 100)) (i32.const 116))
(assert_return (invoke $br_table_with_args "f" (i32.const 6) (i32.const 200)) (i32.const 211))
(assert_return (invoke $br_table_with_args "f" (i32.const 1000) (i32.const 300)) (i32.const 311))

;; multi_predecessor_local_ref
(module $multi_predecessor_local_ref
  (type (;0;) (func (param i32 i32) (result i32)))
  (func (;0;) (type 0) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      local.set 2
    else
      local.get 1
      local.set 2
    end
    local.get 2)
  (export "f" (func 0)))
(assert_return (invoke $multi_predecessor_local_ref "f" (i32.const 0) (i32.const 100)) (i32.const 100))
(assert_return (invoke $multi_predecessor_local_ref "f" (i32.const 1) (i32.const 100)) (i32.const 1))
(assert_return (invoke $multi_predecessor_local_ref "f" (i32.const 1) (i32.const 200)) (i32.const 1))
