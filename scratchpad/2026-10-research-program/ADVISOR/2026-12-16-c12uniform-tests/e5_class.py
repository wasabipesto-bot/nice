"""e5_class: classify E lines of a file: per line m factorisation, g, d, best (q,tau) q<=36, end/m, x as fraction of m."""
import sys
from math import gcd
from fractions import Fraction
from collections import Counter
def fac(n):
    f={};p=2
    while p*p<=n:
        while n%p==0: f[p]=f.get(p,0)+1;n//=p
        p+=1
    if n>1:f[n]=f.get(n,0)+1
    return f
cnt=Counter(); rows=[]
bases=set()
for ln in open(sys.argv[1]):
    if ln.startswith('B'): bases.add(int(ln.split()[1])-1); continue
    if not ln.startswith('E'): continue
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);e=int(e)
    X=pow(x,3,m); best=None
    for q in range(1,37):
        t=(q*X)%m; t=t-m if t>m//2 else t
        if best is None or abs(t)*q<abs(best[1])*best[0]: best=(q,t)
    g=gcd(x*x,m); d=gcd(x**3,m); f=fac(m)
    w=m
    for p in (2,3):
        while w%p==0: w//=p
    rows.append((e/m,m,f,x,s,e,g,d,best,w))
    cnt[(w,g,d,best)]+=1
print('bases',len(bases),'lines',len(rows),'bases with a line',len({r[1] for r in rows}))
for k,v in sorted(cnt.items(),key=lambda kv:-kv[1]): print(k,v)
rows.sort(reverse=True)
for r in rows[:25]: print('%.4f'%r[0],r[1:])
