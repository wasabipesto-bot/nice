# Reading B: recompute B1, R, H, delta, G, D, Corollary P' thresholds with exact rationals where possible.
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
import math
getcontext().prec=50
def t_(a,m): return (a*m-6)/2
def cond(a,m):
    b=m+1; t=t_(a,m)
    lhs2 = m*(4*b-t)**2
    rhs = t*t*(1-Fr(16,b**3))
    return t>0 and rhs>0 and lhs2 < rhs*rhs
def delta(a,m):
    b=m+1;t=t_(a,m); return (Fr(1,2)-Fr(8,b**3))/(2*b/t-Fr(1,2))
def B1(a):
    lo,hi=1,10**10
    while not cond(a,hi): hi*=2
    # condition is monotone (proved); bisect, then verify neighbours
    while hi-lo>1:
        mid=(lo+hi)//2
        if cond(a,mid): hi=mid
        else: lo=mid
    return hi
def Bt(T,r): return (1+Fr(r*r,4)/(T*T))  # divided by sqrt r
def Rof(a,m):
    t=t_(a,m); d=delta(a,m); R=1
    # B_t(R)<d  <=> (1+R^2/(4t^2))^2 < d^2 R
    while not ((1+Fr(R*R,4)/(t*t))**2 < d*d*R): R+=1
    return R
def facts(n):
    f={};p=2
    while p*p<=n:
        while n%p==0: f[p]=f.get(p,0)+1; n//=p
        p+=1
    if n>1: f[n]=f.get(n,0)+1
    return f
def Dof(G):
    best=0
    for g in range(1,G+1):
        v=g
        for p,e in facts(g).items(): v*=p**(e//2)
        best=max(best,v)
    return best
tab={Fr(1,8):(1016260,3978,40.51),Fr(1,10):(2496644,6250,56.66),Fr(3,40):(7940196,11174,87.32),
     Fr(1,14):(9660004,12330,93.96),Fr(1,20):(40450084,25290,160.60),Fr(1,30):(205636324,57130,295.30)}
for a,(B,R,H) in tab.items():
    b1=B1(a); assert cond(a,b1) and not cond(a,b1-1)
    t=t_(a,b1); d=delta(a,b1); r=Rof(a,b1)
    tf=float(t); df=float(d)
    u=r**0.75/(tf*math.sqrt(df))
    Hc=(b1/tf)/(math.pi*math.sqrt(df)*math.sqrt(1-u*u))
    G=int(Fr(b1)/(a*b1-7)); D=Dof(G)
    print(f"a={a} B1={b1}({B}) R={r}({R}) t={tf:.1f} R<t:{r<t} delta={df:.6f} u={u:.4f} H={Hc:.4f}({H}) G={G} D={D} 8D2<B1:{8*D*D<b1} G2<B1:{G*G<b1}")
