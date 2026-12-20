# pairs with x = +-r (mod M), -+r (mod q), m = qM, r^2 = d: t0/m is within O(1/m) of a fraction k/q
import math
def ok(m,x,d):
    return 1<=x<m and math.gcd(x,m)==1 and (x*x-d)%m==0
rows=[]
for d,r in ((1,1),(4,2),(9,3)):
    for q in (3,5,7):
        for base in (16_000_000, 30_000_000, 55_000_000, 240_000_000):
            M=base//q+1
            while math.gcd(M,q*r*2 if r==2 else q*r)!=1: M+=1
            m=q*M
            for s in (1,-1):
                # x == s r mod M, -s r mod q
                x=(s*r*q*pow(q,-1,M) - s*r*M*pow(M,-1,q))%m
                if ok(m,x,d):
                    t=pow(x,3,m); t0=min(t,m-t)
                    if t0>=20: rows.append((m,x,d,1,"rootq q=%d"%q,t0))
for r in rows: print(*r)
