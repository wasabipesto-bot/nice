# Referee A, PR 44: exact test of the §4 label/hit construction on real bases b = 8P+1 (own code).
# Digits come from closed forms (validated against big integers at small P by --validate).
import sys, math
from array import array
def lowstream(num, den, b, K):
    # b-adic digits of num/den (gcd(den,b)=1), K digits
    inv = pow(den % b, -1, b); out = array('q', bytes(8*K)); A = num
    for i in range(K):
        d = (A * inv) % b; out[i] = d; A = (A - d*den)//b
    return out
class Digits:
    def __init__(s, P, a, c, u, v):
        s.P=P; s.m=8*P; s.b=s.m+1; s.L=-(-s.b//5); assert u+v==s.L; s.a=a; s.c=c; s.u=u; s.v=v
        m,b=s.m,s.b
        s.sqlow = lowstream(c*c, m*m, b, v)        # n^2 mod b^v = c^2/m^2
        s.cblow = lowstream(-c**3, m**3, b, v)     # n^3 mod b^v = -c^3/m^3
    def sq(s, end, p):   # square index p: low pos p, high pos 2L-p
        if end=='low':
            assert 0<=p<s.v; return s.sqlow[p]
        assert 1<=p<=s.u-3
        M=s.m*s.m; return (s.a*s.a*pow(s.b, p, M*s.b) % (M*s.b))//M      # r = 2L - pos = p
    def cb(s, end, k):   # cube index k: low pos -k-1, high pos 3L-1-k
        if end=='low':
            pos=-k-1; assert 0<=pos<s.v; return s.cblow[pos]
        assert 2<=k<=s.u-5
        M=s.m**3; return (s.a**3*pow(s.b, k+1, M*s.b) % (M*s.b))//M     # r = 3L - pos = k+1
def validate(P,a,c,u):
    m=8*P;b=m+1;L=-(-b//5);v=L-u
    n=0
    for d in [a]*u+[c]*v: n=n*b+d
    def dg(x):
        o=[]
        while x: x,r=divmod(x,b); o.append(r)
        return o
    d2=dg(n*n); d3=dg(n**3); D=Digits(P,a,c,u,v); bad=0
    for p in range(0,v): bad+= D.sq('low',p)!=d2[p]
    for p in range(2,u-2): bad+= D.sq('high',p)!=d2[2*L-p]
    for k in range(-v,0): bad+= D.cb('low',k)!=d3[-k-1]
    for k in range(2,u-4): bad+= D.cb('high',k)!=d3[3*L-1-k]
    return bad
if sys.argv[1]=='--validate':
    for (P,a,c,u) in ((1009,1000,2002,900),(1013,3002,1234,700),(1019,6,8150,1000),(1021,8166,4,640)):
        print("validate",P,a,c,u,"mismatches",validate(P,a,c,u))
    sys.exit()

def cuberoots(r, P):
    return [x for x in ([pow(r % P, (2*P-1)//3, P)] if P%3==2 else []) ] if P%3==2 else None
def roots_mod_P(r,P):
    if P%3==2: return [pow(r%P,(2*P-1)//3,P)]
    # P = 1 mod 3: brute via generator search on cube roots (P ~ 2e6, fine)
    g=2
    while any(pow(g,(P-1)//f,P)==1 for f in (2,3) ) : g+=1
    # find x with x^3=r: test x = t * w^i
    if pow(r%P,(P-1)//3,P)!=1: return []
    # Tonelli-like: try exponentiation search via discrete log is heavy; brute force over x (2e6) is fine
    return [x for x in range(1,P) if pow(x,3,P)==r%P]

def config(P, q, v0, yP, cube_end, sq_end, sigma, u, v, out):
    m=8*P; N=2*P; b=m+1; L=-(-b//5)
    # lift: y odd, y = yP mod P, 0<y<4P, q*y^3 = 4Ph+v0 with h odd
    ys=[y for y in (yP+j*P for j in range(4)) if 0<y<4*P and y%2==1 and (q*y**3-v0)%(4*P)==0 and ((q*y**3-v0)//(4*P))%2==1]
    if not ys: out.append("no lift %s"%((P,q,v0,yP),)); return
    y=ys[0]; Y=y**3; h=(q*Y-v0)//(4*P)
    # other digit: congruent to sigma*y mod P, odd, != y, also lifted with own relation if possible
    cands=[z for z in ((sigma*y)%P + j*P for j in range(4)) if 0<z<4*P and z%2==1 and z!=y]
    yo=cands[0]
    runlen={'low':v,'high':u}
    # digit at each end: the cube digit sits at cube_end; the other digit at the other end
    other={'low':'high','high':'low'}[cube_end]
    dig={cube_end:2*y, other:2*yo}
    a=dig['high']; c=dig['low']
    D=Digits(P,a,c,u,v)
    ysq=dig[sq_end]//2
    s=(4*ysq*ysq)%m; B2=(4*ysq*ysq)//m; sp=ysq*ysq
    if sq_end=='low': t4=s-B2-1; sig0=s//4
    else: t4=B2-s; sig0=N-s//4
    c1,rho=divmod(t4,4)
    d=min(runlen[cube_end],0.8*P)/P
    S=math.floor((0.7998-d/2)*P)
    assert 2*S+1 <= runlen[sq_end]-3, "square window does not fit"
    if (q,abs(v0))==(3,1): Hc,R=0.07*P, math.floor(0.28*P); pert=False
    elif (q,abs(v0))==(2,6): Hc,R=0.04*P, math.floor(0.41*P); pert=False
    else: Hc,R=0.0375*P, math.floor((d/2-0.1501)*P); pert=True
    H=int(Hc)//4*4
    W0=runlen[cube_end]
    lo,hi = (-W0,-1) if cube_end=='low' else (2,W0-5)
    lo+=q*H; hi-=q*H
    MOD=32*P*P
    def Gc(k0):
        g=(8*P*Y*k0 + Y - 8*P*P*(rho+1) + 4*P*sig0) % MOD
        return g if g< MOD//2 else g-MOD      # centred drift*8P^2, C0 = (raw-g)/MOD
    best=None
    g=(8*P*Y*lo + Y - 8*P*P*(rho+1) + 4*P*sig0) % MOD; step=(8*P*Y)%MOD
    for k0 in range(lo,hi+1):
        gc = g if g<MOD//2 else g-MOD
        if best is None or abs(gc)<abs(best[1]): best=(k0,gc)
        g=(g+step)%MOD
    k0,G0=best
    raw=8*P*Y*k0 + Y - 8*P*P*(rho+1) + 4*P*sig0
    C0=(raw-G0)//MOD; assert (raw-G0)%MOD==0
    d0=G0/(8*P*P)
    bound=max(0,(4-d*abs(v0))/(2*q)+abs(v0)*H/P+7*abs(v0)/(2*q*P))+abs(v0)/P
    Dd=abs(v0)*H/P
    dm=min(0,d0-Dd); dp=max(0,d0+Dd)
    Ilo=sig0-N*dm+4; Ihi=sig0+N-N*dp-4
    zc=(Ilo+Ihi)/2
    ok_len = (Ihi-Ilo) > 2*R
    inv_sp=pow(sp,-1,N)
    nchk=nlab_bad=nsupp=nsupp_arc_fail=ncoll=nsq_bad=0
    for n in range(-H+1,H):
        k=k0+q*n
        z=(Y*k*(k-1)+h*n+C0)%N
        drift=G0+8*v0*n*P
        zl = z + (0 if z>=sig0 else N) - sig0
        arc = 16*P <= 4*zl*P+drift <= 8*P*P-16*P
        label=4*z+rho+(1 if z>=sig0 else 0)
        # is z (lifted into [sig0, sig0+N)) within the C-support around zc?
        zz = z if z>=sig0 else z+N
        insupp = abs(zz - zc) < R
        if insupp:
            nsupp+=1
            if not arc: nsupp_arc_fail+=1
        if arc:
            nchk+=1
            if D.cb(cube_end,k)!=label: nlab_bad+=1
        if insupp and arc:
            p=((z-c1)*inv_sp)%N
            if 2<=p<=2*S:
                sqd=D.sq(sq_end,p)
                if sqd!=label: nsq_bad+=1
                if sqd==D.cb(cube_end,k): ncoll+=1
    # square formula spot check over the window
    sqbad=0
    for p in range(2,2*S+1, 1 if sq_end=='low' else 97):
        f=4*((c1+p*sp)%N)+rho+(1 if (c1+p*sp)%N>=sig0 else 0)
        sqbad += D.sq(sq_end,p)!=f
    out.append(f"P={P} P%3={P%3} (q,v0)=({q},{v0}) y={y} h%2={h%2} other={yo} sigma={sigma} cube={cube_end} sq={sq_end} u={u} v={v} d={d:.4f} H={H} S={S} R={R} pert={pert}"
               f"\n   k0={k0} |d0|={abs(d0):.5f} bound={bound:.5f} ok={abs(d0)<=bound}  interval_len-2R={Ihi-Ilo-2*R:.0f} ok={ok_len}"
               f"\n   arc-checked n={nchk} label mismatches={nlab_bad} | n in C-support={nsupp} of which arc fails={nsupp_arc_fail} | square-label mismatches={nsq_bad} | collisions={ncoll} | square formula mismatches={sqbad}")

P=int(sys.argv[1]); case=sys.argv[2]; sign=int(sys.argv[3]); cube_end=sys.argv[4]; sq_end=sys.argv[5]; sigma=int(sys.argv[6]); orient=sys.argv[7]
q,v0={'31':(3,1),'26':(2,6),'22':(2,2)}[case]; v0*=sign
# target y^3 mod P: q*Y = v0 mod P
r=(v0*pow(q,-1,P))%P
rts=roots_mod_P(r,P)
if case=='22' and P%3==1: rts=[x for x in rts if x not in (1,P-1)]
L=-(-(8*P+1)//5)
short=math.ceil(0.6*P)+5
u,v=(short,L-short) if orient=='hshort' else (L-short,short)
out=[]
if not rts: print("no cube root for",P,case,sign); sys.exit()
config(P,q,v0,rts[0],cube_end,sq_end,sigma,u,v,out)
print("\n".join(out))
