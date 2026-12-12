"""T5 (advisor Section 3, eqs. 38-42): every end-passing word (as t0c) in bases lo..hi; per word the cross-end repeat counts
by kind (SS low-square/high-square, SC, CS, CC), g_a = gcd(a^2, m), g_c = gcd(c^2, m), and when g_a = g_c = g:
dd = ||d1 - d2||_g with d1 = -c^2/m, d2 = a^2/m, and Rj = min over 0<max(|h|,|j|)<=8 of ||h t1 + j t2||_{m/g}.
Claim (40): SS = 0 and Rj large  =>  dd >= 1 - o(1)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import gcd
from t0_crossend import high_forced
from lib import J, K, J_seq
def dist(y,g): r=y%g; return min(r,g-r)
lo,hi=map(int,sys.argv[1:3])
for b in range(lo,hi+1):
    if b%5==1: continue
    L=-(-b//5); m=b-1
    Jc=[J(b,c,L) for c in range(b)]; Ka=[0]+[K(b,a,L) for a in range(1,b)]; mJ=max(Jc)
    for a in range(1,b):
        if Ka[a]+mJ<L: continue
        for c in range(b):
            if c==a or Ka[a]+Jc[c]<L: continue
            S,C=J_seq(b,c,Jc[c]+1)
            for u in range(max(8,L-Jc[c]),min(Ka[a],L-1)+1):
                v=L-u; Sl=set(S[:v]); Cl=set(C[:v]); hs,hc=high_forced(b,a,u); hs=set(hs); hc=set(hc)
                k=(len(Sl&hs),len(Sl&hc),len(Cl&hs),len(Cl&hc))
                ga=gcd(a*a,m); gc=gcd(c*c,m); dd=Rj=None
                if ga==gc:
                    g=ga; mg=m//g
                    dd=float(dist(F(-c*c,m)-F(a*a,m),g)) if False else float(dist(F(-c*c,m)-F(a*a,m),g))
                    if mg>1:
                        t1=pow((-(c*c)//g)%mg,-1,mg); t2=pow((a*a//g)%mg,-1,mg)
                        Rj=min(min((h*t1+j*t2)%mg, mg-(h*t1+j*t2)%mg) for h in range(-8,9) for j in range(-8,9) if (h,j)!=(0,0))
                print(b,a,c,u,v,'SS,SC,CS,CC=',k,'ga,gc=',ga,gc,'dd=',dd,'Rj=',Rj,'mg=',m//gcd(a*a,m),flush=True)
