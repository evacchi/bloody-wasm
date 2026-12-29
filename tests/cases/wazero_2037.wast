;; wazero fuzzcases 2037 (internal/integration_test/fuzzcases, Test2037): 20 results of fuzzed function.
(module $M
  (type (;0;) (func (result i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)))
  (func (;0;) (type 0) (result i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    (local i32)
    i32.const 0
    i32.const 0
    f64.const -0x1.bbbbbbbbbbbbbp-68 (;=-5.87276e-21;)
    f64.const -0x1.bbbbbbbbbbbbbp-68 (;=-5.87276e-21;)
    f64.const -0x1.151c8d497b06p+183 (;=-1.3271e+55;)
    f64.const -0x1.bbbbbbbbbbbbbp-68 (;=-5.87276e-21;)
    f64.const -0x1.c3971a22b233bp+626 (;=-4.91227e+188;)
    f64.const 0x1.a0a0a0a0a0a0ap-863 (;=2.64619e-260;)
    f64.const 0x0p+0 (;=0;)
    f64.const -nan:0xffffb00000030 (;=nan;)
    f64.const 0x0p+0 (;=0;)
    f64.const 0x1.cbbbbbbbbbbbbp+711 (;=1.93461e+214;)
    f64.const -0x1.44590ef194fa2p+1004 (;=-2.17213e+302;)
    f64.const 0x1.3131313131313p-718 (;=8.64563e-217;)
    f64.const 0x1.8a98e9daf4f22p-630 (;=3.45953e-190;)
    f64.const -0x1.8f8f80a0a0aap+912 (;=-5.40379e+274;)
    f64.const 0x1.c6c6c6c6cf1f8p+711 (;=1.91375e+214;)
    f64.const 0x1.c6c6c6c6c6c6cp+711 (;=1.91375e+214;)
    f64.const -0x1.bbbbbbbbbbb6cp-596 (;=-6.68351e-180;)
    f64.const -0x1.ad39a9a9a9a9ap-598 (;=-1.61625e-180;))
  (func (;1;) (type 0) (result i32 i32 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64 f64)
    call 0
    call 0
    br 0 (;@0;))
  (export "" (func 1)))
(assert_return (invoke $M "") (i32.const 0) (i32.const 0) (f64.const -0x1.bbbbbbbbbbbbbp-68) (f64.const -0x1.bbbbbbbbbbbbbp-68) (f64.const -0x1.151c8d497b060p+183) (f64.const -0x1.bbbbbbbbbbbbbp-68) (f64.const -0x1.c3971a22b233bp+626) (f64.const 0x1.a0a0a0a0a0a0ap-863) (f64.const 0x0.0p+0) (f64.const -nan:0xffffb00000030) (f64.const 0x0.0p+0) (f64.const 0x1.cbbbbbbbbbbbbp+711) (f64.const -0x1.44590ef194fa2p+1004) (f64.const 0x1.3131313131313p-718) (f64.const 0x1.8a98e9daf4f22p-630) (f64.const -0x1.8f8f80a0a0aa0p+912) (f64.const 0x1.c6c6c6c6cf1f8p+711) (f64.const 0x1.c6c6c6c6c6c6cp+711) (f64.const -0x1.bbbbbbbbbbb6cp-596) (f64.const -0x1.ad39a9a9a9a9ap-598))
