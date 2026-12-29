# SIMD lane arithmetic against Python as the oracle: extmul, q15mulr,
# swizzle, narrow, avgr, dot, popcnt, extadd, extend, shifts, bitmask,
# all_true, any_true. Random and boundary lanes, where the spec suite
# uses mostly uniform ones and misses swapped halves or wrong widths.
#
#   python3 simd_ops.py > simd_ops.wast
import random, sys
random.seed(11)
def lanes(v,b): return [(v>>(i*b))&((1<<b)-1) for i in range(128//b)]
def pack(ls,b): 
    r=0
    for i,x in enumerate(ls): r|=(x&((1<<b)-1))<<(i*b)
    return r
def sx(x,b): return x-(1<<b) if x>>(b-1) else x
def rnd():
    k=random.random()
    if k<0.3:
        # interesting bytes
        return pack([random.choice([0,1,0x7f,0x80,0xff,0xfe,0x81]) for _ in range(16)],8)
    return random.getrandbits(128)
def extmul(b,half,sign):
    def f(a,c):
        n=128//b
        la=lanes(a,b); lc=lanes(c,b)
        off=0 if half=='low' else n//2
        out=[]
        for i in range(n//2):
            x=la[i+off]; y=lc[i+off]
            if sign=='s': x=sx(x,b); y=sx(y,b)
            out.append(x*y)
        return pack(out,2*b)
    return f
def q15(a,c):
    out=[]
    for x,y in zip(lanes(a,16),lanes(c,16)):
        p=(sx(x,16)*sx(y,16)+0x4000)>>15
        out.append(max(-32768,min(32767,p)))
    return pack(out,16)
def swz(a,c):
    la=lanes(a,8); return pack([la[k] if k<16 else 0 for k in lanes(c,8)],8)
def narrow(b,sign):
    def f(a,c):
        h=b//2
        lo,hi=(-(1<<(h-1)),(1<<(h-1))-1) if sign=='s' else (0,(1<<h)-1)
        return pack([max(lo,min(hi,sx(x,b))) for x in lanes(a,b)+lanes(c,b)],h)
    return f
def avgr(b):
    return lambda a,c: pack([(x+y+1)>>1 for x,y in zip(lanes(a,b),lanes(c,b))],b)
def dot(a,c):
    la=[sx(x,16) for x in lanes(a,16)]; lc=[sx(x,16) for x in lanes(c,16)]
    return pack([la[2*i]*lc[2*i]+la[2*i+1]*lc[2*i+1] for i in range(4)],32)
bins={}
for b,sh in [(8,'i16x8'),(16,'i32x4'),(32,'i64x2')]:
    src={8:'i8x16',16:'i16x8',32:'i32x4'}[b]
    for half in ['low','high']:
        for sg in ['s','u']:
            bins[f'{sh}.extmul_{half}_{src}_{sg}']=extmul(b,half,sg)
bins['i16x8.q15mulr_sat_s']=q15
bins['i8x16.swizzle']=swz
bins['i8x16.narrow_i16x8_s']=narrow(16,'s'); bins['i8x16.narrow_i16x8_u']=narrow(16,'u')
bins['i16x8.narrow_i32x4_s']=narrow(32,'s'); bins['i16x8.narrow_i32x4_u']=narrow(32,'u')
bins['i8x16.avgr_u']=avgr(8); bins['i16x8.avgr_u']=avgr(16)
bins['i32x4.dot_i16x8_s']=dot
def popcnt(a): return pack([bin(x).count('1') for x in lanes(a,8)],8)
def extadd(b,sign):
    def f(a):
        la=lanes(a,b)
        if sign=='s': la=[sx(x,b) for x in la]
        return pack([la[2*i]+la[2*i+1] for i in range(len(la)//2)],2*b)
    return f
def extend(b,half,sign):
    def f(a):
        la=lanes(a,b); n=len(la); off=0 if half=='low' else n//2
        return pack([sx(x,b) if sign=='s' else x for x in la[off:off+n//2]],2*b)
    return f
uns={'i8x16.popcnt':popcnt,
 'i16x8.extadd_pairwise_i8x16_s':extadd(8,'s'),'i16x8.extadd_pairwise_i8x16_u':extadd(8,'u'),
 'i32x4.extadd_pairwise_i16x8_s':extadd(16,'s'),'i32x4.extadd_pairwise_i16x8_u':extadd(16,'u')}
for b,sh,src in [(8,'i16x8','i8x16'),(16,'i32x4','i16x8'),(32,'i64x2','i32x4')]:
    for half in ['low','high']:
        for sg in ['s','u']:
            uns[f'{sh}.extend_{half}_{src}_{sg}']=extend(b,half,sg)
def shift(b,kind):
    def f(a,n):
        k=n%b; m=(1<<b)-1
        out=[]
        for x in lanes(a,b):
            if kind=='shl': out.append((x<<k)&m)
            elif kind=='shr_u': out.append(x>>k)
            else: out.append(sx(x,b)>>k)
        return pack(out,b)
    return f
shs={}
for b,sh in [(8,'i8x16'),(16,'i16x8'),(32,'i32x4'),(64,'i64x2')]:
    for kind in ['shl','shr_s','shr_u']:
        shs[f'{sh}.{kind}']=shift(b,kind)
def bitmask(b): return lambda a: sum(((x>>(b-1))&1)<<i for i,x in enumerate(lanes(a,b)))
def alltrue(b): return lambda a: 1 if all(x!=0 for x in lanes(a,b)) else 0
tests={}
for b,sh in [(8,'i8x16'),(16,'i16x8'),(32,'i32x4'),(64,'i64x2')]:
    tests[f'{sh}.bitmask']=bitmask(b); tests[f'{sh}.all_true']=alltrue(b)
tests['v128.any_true']=lambda a: 1 if a else 0
w=sys.stdout.write
def v(x): return f'(v128.const i64x2 {x&((1<<64)-1)} {x>>64})'
w('(module\n')
for op in bins: w(f'  (func (export "{op}") (param v128 v128) (result v128) ({op} (local.get 0) (local.get 1)))\n')
for op in uns: w(f'  (func (export "{op}") (param v128) (result v128) ({op} (local.get 0)))\n')
for op in shs: w(f'  (func (export "{op}") (param v128 i32) (result v128) ({op} (local.get 0) (local.get 1)))\n')
for op in tests: w(f'  (func (export "{op}") (param v128) (result i32) ({op} (local.get 0)))\n')
w(')\n')
def sparse():
    k=random.random()
    if k<0.2: return 0
    if k<0.5:
        b=random.choice([8,16,32,64])
        return pack([random.choice([0,random.getrandbits(b)|1]) for _ in range(128//b)],b)
    return rnd()
for op,f in bins.items():
    for _ in range(40):
        a,c=rnd(),rnd()
        if op=='i8x16.swizzle': c=pack([random.choice([random.randrange(16),random.randrange(256)]) for _ in range(16)],8)
        w(f'(assert_return (invoke "{op}" {v(a)} {v(c)}) {v(f(a,c))})\n')
for op,f in uns.items():
    for _ in range(40):
        a=rnd(); w(f'(assert_return (invoke "{op}" {v(a)}) {v(f(a))})\n')
for op,f in shs.items():
    for _ in range(40):
        a=rnd(); n=random.choice([random.randrange(70),random.getrandbits(32)])
        w(f'(assert_return (invoke "{op}" {v(a)} (i32.const {n-(1<<32) if n>>31 else n})) {v(f(a,n))})\n')
for op,f in tests.items():
    for _ in range(40):
        a=sparse(); w(f'(assert_return (invoke "{op}" {v(a)}) (i32.const {f(a)}))\n')
