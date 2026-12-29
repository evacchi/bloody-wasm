;; wazero wazevo e2e (internal/engine/wazevo/e2e_test.go TestE2E, testcases/testcases.go): v128.bitselect and i8x16.shuffle lane patterns.

;; vector_bit_select
(module $vector_bit_select
  (type (;0;) (func (param v128 v128 v128) (result v128 v128)))
  (func (;0;) (type 0) (param v128 v128 v128) (result v128 v128)
    local.get 0
    local.get 1
    local.get 2
    v128.bitselect
    local.get 2)
  (export "f" (func 0)))
(assert_return (invoke $vector_bit_select "f" (v128.const i64x2 1 2) (v128.const i64x2 3 4) (v128.const i64x2 5 6)) (v128.const i64x2 3 2) (v128.const i64x2 5 6))

;; vector_shuffle
(module $vector_shuffle
  (type (;0;) (func (param v128 v128) (result v128)))
  (func (;0;) (type 0) (param v128 v128) (result v128)
    local.get 0
    local.get 1
    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31)
  (export "f" (func 0)))
(assert_return (invoke $vector_shuffle "f" (v128.const i64x2 16843009 33686018) (v128.const i64x2 50529027 67372036)) (v128.const i64x2 16843009 67372036))
(assert_return (invoke $vector_shuffle "f" (v128.const i64x2 50529027 67372036) (v128.const i64x2 16843009 33686018)) (v128.const i64x2 50529027 33686018))
(assert_return (invoke $vector_shuffle "f" (v128.const i64x2 0 4294967295) (v128.const i64x2 4294967295 0)) (v128.const i64x2 0 0))
(assert_return (invoke $vector_shuffle "f" (v128.const i64x2 4294967295 0) (v128.const i64x2 0 4294967295)) (v128.const i64x2 4294967295 4294967295))
(assert_return (invoke $vector_shuffle "f" (v128.const i64x2 0 286331153) (v128.const i64x2 286331153 4294967295)) (v128.const i64x2 0 4294967295))

;; vector_shuffle (1st only)
(module $vector_shuffle_1st_only
  (type (;0;) (func (param v128 v128) (result v128)))
  (func (;0;) (type 0) (param v128 v128) (result v128)
    local.get 0
    local.get 1
    i8x16.shuffle 1 1 1 1 0 0 0 0 10 10 10 10 0 0 0 0)
  (export "f" (func 0)))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 2826 786432) (v128.const i64x2 18446744073709551615 18446744073709551615)) (v128.const i64x2 723401728397609739 723401728414452748))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 16843009 33686018) (v128.const i64x2 50529027 67372036)) (v128.const i64x2 72340172838076673 72340172854919682))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 50529027 67372036) (v128.const i64x2 16843009 33686018)) (v128.const i64x2 217020518514230019 217020518531073028))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 0 4294967295) (v128.const i64x2 4294967295 0)) (v128.const i64x2 0 4294967295))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 4294967295 0) (v128.const i64x2 0 4294967295)) (v128.const i64x2 18446744073709551615 18446744069414584320))
(assert_return (invoke $vector_shuffle_1st_only "f" (v128.const i64x2 0 286331153) (v128.const i64x2 286331153 4294967295)) (v128.const i64x2 0 286331153))

;; vector_shuffle (2nd only)
(module $vector_shuffle_2nd_only
  (type (;0;) (func (param v128 v128) (result v128)))
  (func (;0;) (type 0) (param v128 v128) (result v128)
    local.get 0
    local.get 1
    i8x16.shuffle 17 17 17 17 16 16 16 16 26 26 26 26 16 16 16 16)
  (export "f" (func 0)))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 18446744073709551615 18446744073709551615) (v128.const i64x2 2826 786432)) (v128.const i64x2 723401728397609739 723401728414452748))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 16843009 33686018) (v128.const i64x2 50529027 67372036)) (v128.const i64x2 217020518514230019 217020518531073028))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 50529027 67372036) (v128.const i64x2 16843009 33686018)) (v128.const i64x2 72340172838076673 72340172854919682))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 0 4294967295) (v128.const i64x2 4294967295 0)) (v128.const i64x2 18446744073709551615 18446744069414584320))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 4294967295 0) (v128.const i64x2 0 4294967295)) (v128.const i64x2 0 4294967295))
(assert_return (invoke $vector_shuffle_2nd_only "f" (v128.const i64x2 0 286331153) (v128.const i64x2 286331153 4294967295)) (v128.const i64x2 1229782938247303441 1229782942255939583))

;; vector_shuffle (mixed)
(module $vector_shuffle_mixed
  (type (;0;) (func (param v128 v128) (result v128)))
  (func (;0;) (type 0) (param v128 v128) (result v128)
    local.get 0
    local.get 1
    i8x16.shuffle 0 17 2 19 4 21 6 23 8 25 10 27 12 29 14 31)
  (export "f" (func 0)))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 18377218689293811461 18376092772206837505) (v128.const i64x2 1801184760341403135 1512949986076070399)) (v128.const i64x2 1731659375925662981 1442298684573356289))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 16843009 33686018) (v128.const i64x2 50529027 67372036)) (v128.const i64x2 50397953 67240962))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 50529027 67372036) (v128.const i64x2 16843009 33686018)) (v128.const i64x2 16974083 33817092))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 0 4294967295) (v128.const i64x2 4294967295 0)) (v128.const i64x2 4278255360 16711935))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 4294967295 0) (v128.const i64x2 0 4294967295)) (v128.const i64x2 16711935 4278255360))
(assert_return (invoke $vector_shuffle_mixed "f" (v128.const i64x2 0 286331153) (v128.const i64x2 286331153 4294967295)) (v128.const i64x2 285217024 4279369489))
