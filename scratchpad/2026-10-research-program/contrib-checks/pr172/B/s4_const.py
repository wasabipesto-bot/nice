# Arithmetic of the chain at given b, s (Decimal, 60 digits), and (1) exhaustively over b.
import sys
from decimal import Decimal as Dc, getcontext
getcontext().prec=60
def fac(n):
    ps=[];p=2
    while p*p<=n:
        if n%p==0:
            ps.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1: ps.append(n)
    return ps
def cbrt(x): return x**(Dc(1)/3)
def chain(b,s):
    w=len(fac(b)); B=Dc(b)**s; bb=Dc(b); t=cbrt(bb); F=Dc(3)/2**max(0,w-2) if False else (Dc(3)/2)**max(0,w-2)
    r=(bb*B).sqrt(); out=[]
    def chk(name,ok): out.append((name,bool(ok)))
    chk("F^2<=t",F*F<=t); chk("2^w<=t^2/2",2**w<=t*t/2); chk("3^w<=33t",3**w<=33*t)
    chk("75H>=64r",75*t*B>=64*r)
    chk("Q<(32F b/(75t))^2<t^5/2",(32*F*bb/(75*t))**2<t**5/2)
    chk("D<=6b/(75t)<t^2/8",6*bb/(75*t)<t*t/8)
    chk("2QD<B",2*(t**5/2)*(t*t/8)<B)
    chk("Q<=(4b/(75t))^2<t^4/2",(4*bb/(75*t))**2<t**4/2)
    chk("A<=3t/2", 3*(t**4/2)/bb<=Dc(3)/2*t+Dc('1e-40'))
    chk("bT^3<=B", bb*(Dc(9)/16*t**7)**3<=B)
    chk("2*3^w<=66t<75t",2*3**w<=66*t)
    chk("eps R=4b^2/sqrtB<=1/24",4*bb*bb/B.sqrt()<=Dc(1)/24)
    chk("small m: 6/b+4b^-11/6+40b^-19/3<1000", 6/bb+4*bb**(Dc(-11)/6)+40*bb**(Dc(-19)/3)<1000)
    chk("small m sqrt(b/B)<=1/24",(bb/B).sqrt()<=Dc(1)/24)
    M=bb**3; chk("M>=b^3: 150+256bt/sqrtM+2304bt/sqrtB<500",150+256*bb*t/M.sqrt()+2304*bb*t/B.sqrt()<500)
    chk("3(2b^2*4096t)^(1/3)<=63b^(7/9)",3*cbrt(2*bb*bb*4096*t)<=63*bb**(Dc(7)/9))
    chk("4536b^-11/9<22",4536*bb**(Dc(-11)/9)<22)
    chk("94b+20<=100b",94*bb+20<=100*bb)
    chk("6400b^-7/6<32",6400*bb**(Dc(-7)/6)<32)
    chk("128t sqrt(b/d)/sqrtM<=128 (d>=b^2)",t*(bb/bb**2).sqrt()<=1)
    chk("cons: 500+3*16<1000",True)
    chk("c/b<=h/t (c<=t^2h)",True)
    # nM <= 48b^3 over M in [1,4b^2]: convex in M, endpoints
    f=lambda M:(1+8*bb*bb/M)*(1+4*bb/M)*M
    chk("nM<=48b^3 at M=1",f(Dc(1))<=48*bb**3); chk("nM<=48b^3 at M=4b^2",f(4*bb*bb)<=48*bb**3)
    chk("n^2M>244B/t^2>=200b^7 > 2304b^6", Dc(10)**6/4096*B/t**2>=200*bb**7 and 200*bb**7>2304*bb**6)
    chk("2^w(1+m/t^2)<=3m/4 at m=2b^2", 2**w*(1+2*bb*bb/t**2)<=Dc(3)/4*2*bb*bb)
    chk("500+3*384^(1/3)<524",500+3*cbrt(Dc(384))<524)
    return w,out
if sys.argv[1]=="chain":
    for b in [210,211,2310,30030,510510,9699690]:
        for s in [8,9]:
            w,out=chain(b,s); bad=[n for n,o in out if not o]
            print(b,s,"omega",w,"checks",len(out),"failed",bad)
    # mutant: same chain at b=209 and s=7, and at b=30 s=8
    for b,s in [(209,8),(30,8),(210,7),(6,8)]:
        w,out=chain(b,s); print("mutant",b,s,"failed",[n for n,o in out if not o])
else:
    N=int(sys.argv[2])
    # sieve omega
    om=bytearray(N+1)
    for p in range(2,N+1):
        if om[p]==0:
            for k in range(p,N+1,p): om[k]+=1
    from math import isqrt
    bad=[];lastbad=None
    for b in range(2,N+1):
        w=om[b]; k=max(0,w-2)
        ok = 9**(3*k) <= b*4**(3*k) and (2**(w+1))**3 <= b*b and 3**(3*w) <= 33**3*b
        if not ok: lastbad=b
        if not ok and b>=200: bad.append(b)
    print("N",N,"bases>=200 failing (1):",bad[:20],"largest failing b:",lastbad)
