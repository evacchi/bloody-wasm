# SIMD i64x2 compares and multiply, against Python as the oracle.
# Boundary pairs (sign bit, 32-bit carries) catch overflow-unsafe
# lowerings the spec suite misses.
#
#   python3 simd_i64.py > simd_i64.wast
import random, sys
random.seed(7)
M64=(1<<64)-1
def s64(x): return x-(1<<64) if x>>63 else x
interesting=[0,1,M64,1<<63,(1<<63)-1,(1<<63)+1,0xffffffff,1<<32,0x80000000,0x7fffffff,0xfffffffe00000001]
def vals(n):
    out=[]
    for a in interesting:
        for b in interesting:
            out.append((a,b))
    for _ in range(n):
        out.append((random.getrandbits(64),random.getrandbits(64)))
    return out
ops={
 'i64x2.gt_s':lambda a,b: M64 if s64(a)>s64(b) else 0,
 'i64x2.lt_s':lambda a,b: M64 if s64(a)<s64(b) else 0,
 'i64x2.le_s':lambda a,b: M64 if s64(a)<=s64(b) else 0,
 'i64x2.ge_s':lambda a,b: M64 if s64(a)>=s64(b) else 0,
 'i64x2.mul':lambda a,b: (a*b)&M64,
}
w=sys.stdout.write
w('(module\n')
for i,op in enumerate(ops):
    w(f'  (func (export "{op}") (param v128 v128) (result v128) ({op} (local.get 0) (local.get 1)))\n')
w(')\n')
for op,f in ops.items():
    vs=vals(60)
    for k in range(0,len(vs)-1,2):
        (a0,b0),(a1,b1)=vs[k],vs[k+1]
        w(f'(assert_return (invoke "{op}" (v128.const i64x2 {a0} {a1}) (v128.const i64x2 {b0} {b1})) (v128.const i64x2 {f(a0,b0)} {f(a1,b1)}))\n')
