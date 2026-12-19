# Exact check of the section-2 coordinates of PR 94 (my own code, Fractions). Referee B.
import random
from fractions import Fraction as Fr
from math import gcd, floor
random.seed(94)
def frac(q): return q - floor(q)
def build_u(h,Z,a,N):
    D=Z*Z; x=Z+a*N; c=2*Z*a+a*a*N
    u0 = (-pow(N,-1,D))%D if D>1 else 0
    br = (c+u0*(D+c*N)); assert br % D == 0
    v = (-(br//D)*pow(x*x % h, -1, h)) % h if h>1 else 0
    return u0+D*v
bad=0; cases=0; shiftcases=0
for it in range(4000):
    Z=random.choice([1,-1,2,-2]); D=Z*Z
    h=random.randint(1,40)
    a = random.randint(1,h-1) if h>1 else (0 if Z>0 else 1)
    if gcd(a,h)!=1: continue
    N=random.randint(5,10**6)
    if gcd(N,D)!=1: continue
    m=h*N; x=Z+a*N
    if not (1<=x<m) or gcd(x,m)!=1: continue
    eps=random.choice([1,-1])
    k = eps*random.randint(2,40000)
    X=x**3; C=k*(k-1)//2; lam=Fr(1,m)
    c=2*Z*a+a*a*N; psi=3*Z*a*a+a**3*N; e=3*D*a+N*psi
    assert x*x==D+c*N and X==Z**3+N*e
    u=build_u(h,Z,a,N); assert (1+u*N)%D==0
    R=(1+u*N)//D; assert (R*x*x-1)%m==0
    F=X*(C+Fr(k,m)+Fr(1,m*m)); A=F-eps*Fr(x*x,m)
    P=h*e*k+psi-eps*c*h; tau=frac(Fr(P,h*h))
    V=h*h*e*C+h*psi*k+a**3+eps*c*h*h
    sigma=(Z**3*k+Fr(3*D*a,h)-eps*D)*lam+Z**3*lam**2
    delta=(Z**3*C+Fr(3*D*a*k,h)+Fr(3*Z*a*a,h*h)+eps*D)*lam+(Z**3*k+Fr(3*D*a,h))*lam**2+Z**3*lam**3
    ok=True
    for i in (0,1):
        j=X*C+P//(h*h)+i
        t=A-j
        ok &= (t==tau-i+sigma)
        ok &= (F/m+eps*Fr(x*x,m) == Fr(V,h**3)+delta)
        Y=V-eps*(c*h*h+a*a*h)+u*j*h*h
        rhs=(Fr(Y,h**3)+delta-eps*D*lam-eps*(Fr(2*Z*a,h)+D*lam)*lam-t*lam)/D
        ok &= (frac(Fr(R*j,m))==frac(rhs))
        # error bounds of section 3 (B,G) when lam<=1/M is replaced by the actual lam: check |delta-L lam|<=B lam, |sigma|<=G lam
        B=3*D*abs(k)+3*abs(Z)+D+1; G=abs(Z)**3*abs(k)+4*D+1
        if m>=16_000_000:
            ok &= abs(delta-Z**3*C*lam)<=B*lam and abs(sigma)<=G*lam
    # grouping: N' = N + D h^2 l
    l=random.randint(1,50); N2=N+D*h*h*l; m2=h*N2; x2=Z+a*N2
    if gcd(x2,m2)==1:
        shiftcases+=1
        u2=build_u(h,Z,a,N2)
        ok &= (u2-u)%(D*h)==0
        c2=2*Z*a+a*a*N2; psi2=3*Z*a*a+a**3*N2; e2=3*D*a+N2*psi2; X2=x2**3
        P2=h*e2*k+psi2-eps*c2*h; V2=h*h*e2*C+h*psi2*k+a**3+eps*c2*h*h
        T=D*h**3
        ok &= (V2-V)%T==0 and (P2-P-D*h*h*l*a**3)%T==0
        ok &= frac(Fr(P2,h*h))==tau
        j=X*C+P//(h*h); j2=X2*C+P2//(h*h)
        Y=V-eps*(c*h*h+a*a*h)+u*j*h*h; Y2=V2-eps*(c2*h*h+a*a*h)+u2*j2*h*h
        n=(u*a**3*l)%h
        ok &= frac(Fr(Y2,T)-Fr(Y,T)-Fr(n,h))==0
    cases+=1
    if not ok:
        bad+=1; print("FAIL",h,Z,a,N,eps,k)
print("cases",cases,"grouping cases",shiftcases,"failures",bad)
