# Experiment 4a: arithmetic lemmas 2.1, 2.2, 2.4, 2.5, 2.7, 2.9 by brute force from the definitions.
import sys, time, random
sys.path.insert(0, '.')
from ra import *
from fractions import Fraction
from math import gcd
t0=time.time()
def consts(b):
    p=b-1; d = p if p%2 else 2*p
    return p,d
# 2.1
for b in range(3, 500):
    p,d=consts(b)
    assert gcd(d,b)==1 and pow(b, d**3, d**3)==1
print('2.1 ok b<500',flush=True)
def is_prime(n): return n>=2 and all(n%r for r in range(2,int(n**.5)+1))
def coset(b,kp,delta):
    p,d=consts(b); g=gcd(3*kp, d*d//p)
    assert (d*d)%(g*p)==0
    return [xi for xi in range(d*d) if (xi-3*kp*delta)%(g*p)==0], g
def omega(b,kp,delta):
    p,d=consts(b); K,g=coset(b,kp,delta)
    v=[Fraction(0)]*b
    for xi in K: v[(b*xi)//(d*d)] += Fraction(1,len(K))
    return v
ncos=0
for b in range(4, 34):
    p,d=consts(b); d2=d*d
    Cglob=Calc(b,d2,mult_order(b,d2),mult_order(b,d2))
    for kp in (1,2):
        g=gcd(3*kp,d2//p); U=d2//g
        assert (g*p) and (d*gcd(3,d))%(g*p)==0 and gcd(3*kp//g,p)==1          # 2.4(a)
        us=[Fraction(0)]*b
        seen=set()
        for delta in range(p):
            K,_=coset(b,kp,delta); Ks=set(K); ncos+=1
            assert (0 in Ks)==(delta%p==0)                                    # (b)
            assert not (Ks & seen); seen|=Ks                                  # disjoint
            assert set((b*xi)%d2 for xi in K)==Ks                             # (c)
            # (d): Lambda uniform mod d2/p -> xi0+3kp p Lambda uniform on K
            xi0=K[len(K)//2]
            cnt={}
            for Lam in range(d2//p):
                y=(xi0+3*kp*p*Lam)%d2; cnt[y]=cnt.get(y,0)+1
            assert set(cnt)==Ks and len(set(cnt.values()))==1
            # also Lambda = difference of two uniforms on {0..4p-1}: uniform mod 4p hence mod d2/p
            assert (4*p)%(d2//p)==0
            if delta:
                om=omega(b,kp,delta)
                # (e): average of pi over the lift equals omega: check directly with pi from the definition (D=d2)
                C=Cglob
                for xi in (K[0],K[-1]):
                    av=[Fraction(0)]*b
                    for Lam in range(d2//p):
                        pv=C.pi((xi+3*kp*p*Lam)%d2,1)
                        for c in range(b): av[c]+=Fraction(pv[c],C.P*(d2//p))
                    assert av==om, ('2.4e',b,kp,delta)
                if is_prime(p) and p>=5:
                    a=(3*kp*delta)%p
                    for xi in K:
                        pv=C.pi(xi,1)
                        assert [Fraction(x,C.P) for x in pv]==[Fraction(0) if c==p-a else Fraction(1,p) for c in range(b)]==om   # (f)
                for c in range(b): us[c]+=om[c]/(p-1)
        # 2.5: law of floor(bR'/U), R' uniform on {0..U-1}\pZ
        law=[Fraction(0)]*b; tot=0
        for R in range(U):
            if R%p: law[(b*R)//U]+=1; tot+=1
        law=[x/tot for x in law]
        assert law==us, ('2.5 law',b,kp)
        assert all(abs(us[c]-Fraction(1,b))<=Fraction(2,1)/(U*(1-Fraction(1,p)))<=Fraction(6,p*(p-1)) for c in range(b)) or p<3, ('2.5 bound',b,kp)
        assert all(us[c]==us[p-c] for c in range(b))
        if is_prime(p) and p>=5:
            assert us[0]==us[p]==Fraction(1,p) and all(us[c]==Fraction(p-2,p*(p-1)) for c in range(1,p))
print('2.4, 2.5 ok for 4<=b<34 (%d cosets), %.1fs'%(ncos,time.time()-t0))
# 2.7 lattice
random.seed(5)
for b in list(range(7,40))+[64,100,217]:
    p=b-1
    def dvec(c):
        v=[0]*b
        if c<p: v[c+1]+=1; v[c]-=1; v[1]-=1; v[0]+=1
        else: v[0]+=2; v[p]-=1; v[1]-=1; v[b-5]+=1; v[b-6]-=1
        return v
    ds={c:dvec(c) for c in range(1,p+1)}
    for c in ds: assert sum(ds[c])==0 and sum(i*ds[c][i] for i in range(b))%p==0
    for rep in range(30):
        mx=random.choice([1,2,50,10**6])
        v=[random.randint(-mx,mx) for _ in range(b)]
        # project into Lambda: fix sum via coordinate 0, moment via coordinate 1 / 0
        v[0]-=sum(v)
        r=sum(i*v[i] for i in range(b))%p
        v[1]-=r; v[0]+=r
        assert sum(v)==0 and sum(i*v[i] for i in range(b))%p==0
        ap=-sum(i*v[i] for i in range(b))//p
        vp=[v[i]-ap*ds[p][i] for i in range(b)]
        a={p:ap}
        for i in range(1,p): a[i]=sum(vp[c] for c in range(i+1,b))
        rec=[0]*b
        for c in a:
            for i in range(b): rec[i]+=a[c]*ds[c][i]
        assert rec==v
        M=max(abs(t) for t in v)
        assert all(abs(a[c])<=(p+1)*(p+2)*M for c in a)
print('2.7 ok')
# 2.8/2.9 collision integers (with P = d^3 as in the proof)
for b in list(range(7,30))+[32,33,64,65,217,218]:
    p,d=consts(b); P=d**3
    L0=d*d*((p*p*pow(d*d,-1,b*b))%(b*b))
    assert L0%(d*d)==0 and L0%(b*b)==(p*p)%(b*b) and (p%2==0 or L0==p*p)
    X=L0**3
    h=P
    while b**h<=6*X: h+=P
    assert X%b==1 and (X//b)%b==b-6
    for c in range(1,p+1):
        ac=-((-c*b**h)//(6*X)); rc=6*X*ac-c*b**h
        assert 0<=rc<6*X<b**h
        Kal=(X+c)*b**h+rc; Ksep=X*b**(h+3*P)+c*b**h+rc
        w=((ndigits(Ksep,b)//P)+1)*P
        if b<=12 or c in (1,p-1,p):
            ca=digit_counts(Kal,b); cs=digit_counts(Ksep,b)
            ca[0]+=w-sum(ca); cs[0]+=w-sum(cs)
            diff=[ca[i]-cs[i] for i in range(b)]
            v=[0]*b
            if c<p: v[c+1]+=1; v[c]-=1; v[1]-=1; v[0]+=1
            else: v[0]+=2; v[p]-=1; v[1]-=1; v[b-5]+=1; v[b-6]-=1
            assert diff==v, (b,c)
        assert L0*ac<=L0*b**h
print('2.8/2.9 ok  %.1fs'%(time.time()-t0))
