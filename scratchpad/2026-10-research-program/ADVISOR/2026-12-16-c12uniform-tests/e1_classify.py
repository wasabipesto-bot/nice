"""e1: classify the long ends of bases 1,001..1e6 (E lines). Std lib only."""
import sys
from math import gcd
from collections import Counter, defaultdict
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
def fac(n):
    f={};p=2
    while p*p<=n:
        while n%p==0: f[p]=f.get(p,0)+1; n//=p
        p+=1 if p==2 else 2
    if n>1: f[n]=f.get(n,0)+1
    return f
cache={}
rows=[]
for ln in open(F):
    _,b,x,s,e=ln.split(); b=int(b);x=int(x);e=int(e);m=b-1
    rows.append((m,x,s,e))
print('lines',len(rows),'bases',len({r[0] for r in rows}))
rat=[e/m for m,x,s,e in rows]
print('end/m min %.4f max %.4f'%(min(rat),max(rat)))
# shape of m: G = m / largest prime factor
shape=Counter(); gd=Counter(); qt=Counter(); bigG=[]
off=Counter(); ratios=defaultdict(list)
for m,x,s,e in rows:
    if m not in cache: cache[m]=fac(m)
    f=cache[m]; P=max(f); G=m//P if f[P]==1 else None
    shp = ('G=%d'%G if G is not None and G<=40 else ('P^k' if G is None else 'G>40'))
    shape[shp]+=1
    g=gcd(x*x,m); d=gcd(x**3,m); gd[(g,d)]+=1
    # best small (q,tau) with q*x^3 = tau mod m, q<=12
    X=pow(x,3,m); best=None
    for q in range(1,13):
        t=(q*X)%m
        if t>m//2: t-=m
        if best is None or abs(t)*q<abs(best[1])*best[0]: best=(q,t)
    qt[best]+=1
    # x as (p/Q) m + o, Q<=12, |o| minimal
    bo=None
    for Q in range(1,13):
        p=round(x*Q/m); o=x*Q-p*m
        if bo is None or abs(o)<abs(bo[2]): bo=(p,Q,o)
    p,Q,o=bo; from fractions import Fraction
    fr=Fraction(p,Q); 
    off[(str(fr), o)]+=1
    ratios[shp].append(e/m)
print('shape of m (lines):',shape.most_common(20))
print('(g,d):',gd.most_common(20))
print('best (q,tau), q<=12 min q|tau|:',qt.most_common(30))
print('x ~ (p/Q)m + o/Q (Q<=12), top:',off.most_common(40))
for k,v in sorted(ratios.items(),key=lambda kv:-len(kv[1]))[:15]:
    v.sort(); print(k,len(v),'end/m median %.4f max %.4f'%(v[len(v)//2],v[-1]))
