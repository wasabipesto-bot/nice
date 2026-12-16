"""e3: generalised reflection wall (Lemma W with any divisor D of m, centre modulus M = m/D, composite allowed).
For each long-end line: min over q<=12, D|m (qD>=4, 6|tau|qD^2<=m, congruence solvable) of
bound = step + 4qD + 5, step = M/gcd(2tau, M).  Report: violations (end > bound), and how many long ends
have bound < m/10 (would contradict), and the distribution of the best bound / m."""
from math import gcd
from collections import Counter
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
def divisors(n):
    ds=[1];p=2;k=n
    f={}
    while p*p<=k:
        while k%p==0: f[p]=f.get(p,0)+1;k//=p
        p+=1
    if k>1:f[k]=f.get(k,0)+1
    for p,e in f.items(): ds=[d*p**i for d in ds for i in range(e+1)]
    return sorted(ds)
cache={}; viol=0; contra=0; n=0; hist=Counter(); why=Counter()
for ln in open(F):
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);e=int(e); n+=1
    ds=cache.get(m) or divisors(m); cache[m]=ds
    X=x**3; best=None; arg=None
    for q in range(1,13):
        t=(q*X)%m; t=t-m if t>m//2 else t
        if t==0: continue
        z=(q*X-t)//m
        for D in ds:
            if q*D<4 or 6*abs(t)*q*D*D>m: continue
            M=m//D; g=gcd(2*t,M); rhs=-2*z-t*(2*q*D-1)
            if rhs%g: continue
            bd=M//g+4*q*D+5
            if best is None or bd<best: best=bd; arg=(q,t,D,M//g)
    if best is None: why['no admissible D']+=1; hist['none']+=1; continue
    if e>best: viol+=1; print('VIOL',m,x,s,e,best,arg)
    if best<m/10: contra+=1
    hist[round(best/m,2)]+=1; why[('D',arg[2],'gcd',M//arg[3] if False else None)]+=0
print('lines',n,'violations',viol,'best bound < m/10:',contra)
print('best bound/m histogram:',sorted(hist.items(),key=lambda kv:str(kv[0]))[:30])
print(why.most_common(5))
