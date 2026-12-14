# Advisor Lemma 3: cumulative coefficients of P^3, P = 1 + a X^u - (1+a) X, against its table.
from fractions import Fraction as F
from itertools import product
def cum(a,u):
    sites={0:F(1),u:a,F(1):-(1+a)}; P3={}
    for (e1,c1),(e2,c2),(e3,c3) in product(sites.items(),repeat=3):
        P3[e1+e2+e3]=P3.get(e1+e2+e3,0)+c1*c2*c3
    out=[];s=0
    for e in sorted(P3):
        s+=P3[e]; out.append((e,s))
    return out
def table(a,u):
    t=[(0,1),(u,1+3*a),(2*u,1+3*a+3*a*a)]
    if u<F(1,3): t+=[(3*u,(1+a)**3),(1,(1+a)*(a*a+2*a-2))]
    else: t+=[(1,3*a*a-2),(3*u,(1+a)*(a*a+2*a-2))]
    t+=[(1+u,(1+a)*(a*a-4*a-2)),(1+2*u,-2*(1+a)**3),(2,(1+a)**2*(1-2*a)),(2+u,(1+a)**3),(3,0)]
    return t
bad=0;n=0
import random; random.seed(1)
for _ in range(2000):
    a=F(random.randint(-30,30),random.randint(1,12))
    if a in (0,-1): continue
    u=F(random.randint(1,59),120)
    if u in (F(1,3),): continue
    c=cum(a,u); n+=1
    if c!=table(a,u): bad+=1; 
    if bad==1 and c!=table(a,u): print("first mismatch",a,u,c,table(a,u)); bad+=0
print("cases",n,"mismatches",bad)
# zero-length accounting: total length of gaps (between consecutive sites in [0,3]) with zero cumulative coefficient
worst=F(0)
for _ in range(3000):
    a=F(random.randint(-30,30),random.randint(1,12))
    if a in (0,-1): continue
    u=F(random.randint(1,60),120)
    c=cum(a,u); z=sum(c[i+1][0]-c[i][0] for i in range(len(c)-1) if c[i][1]==0)
    worst=max(worst,z)
for a in (F(-1,3),F(1,2)):
    for u in (F(1,6),F(1,4),F(1,3),F(2,5),F(1,2)):
        c=cum(a,u); z=sum(c[i+1][0]-c[i][0] for i in range(len(c)-1) if c[i][1]==0); worst=max(worst,z)
print("max zero-coefficient length (span 3):",worst)
