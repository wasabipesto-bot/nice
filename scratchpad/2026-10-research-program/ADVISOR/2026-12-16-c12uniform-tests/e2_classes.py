"""e2: per (g,d,q,tau,G) class: counts, end/m range, end - m/(2G) etc; list the odd shapes."""
from math import gcd
from collections import defaultdict
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
def fac(n):
    f={};p=2
    while p*p<=n:
        while n%p==0: f[p]=f.get(p,0)+1; n//=p
        p+=1 if p==2 else 2
    if n>1: f[n]=f.get(n,0)+1
    return f
C=defaultdict(list); odd=[]; cache={}
for ln in open(F):
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);e=int(e)
    f=cache.get(m) or fac(m); cache[m]=f
    P=max(f); G=m//P**f[P]
    X=pow(x,3,m); best=None
    for q in range(1,13):
        t=(q*X)%m; t= t-m if t>m//2 else t
        if best is None or abs(t)*q<abs(best[1])*best[0]: best=(q,t)
    g=gcd(x*x,m); d=gcd(x**3,m)
    key=(g,d,best[0],best[1],G if f[P]==1 else 'pk:'+str(f)) 
    C[key].append((e/m,e,m,x,s))
    if f[P]>1 or G>9 : odd.append((m,f,x,s,e,round(e/m,4),best))
ks=sorted(C,key=lambda k:-len(C[k]))
for k in ks[:40]:
    v=C[k]; r=sorted(a[0] for a in v); 
    # end - m/(2G)?
    print(k,len(v),'end/m %.4f..%.4f'%(r[0],r[-1]), 'sides',sum(1 for a in v if a[4]=='J'),'J', 'x=m-2:',sum(1 for a in v if a[3]==a[2]-2))
print('nonGP lines:')
for o in odd: print(o)
