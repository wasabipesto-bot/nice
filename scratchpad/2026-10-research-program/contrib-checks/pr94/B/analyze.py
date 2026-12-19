# Referee B, PR 94: summarise exact ends.
import sys
from collections import defaultdict
best=defaultdict(lambda:(0,None)); cnt=defaultdict(int); longs=[]; capped=0
bymod=defaultdict(lambda:(0,None)); t0small=[]
for fn in sys.argv[1:]:
    for l in open(fn):
        m,x,tag,J,K,cp=l.split(); m=int(m); x=int(x); J=int(J); K=int(K)
        E=-(-m//10); f=tag.split(',')
        if cp=='1': capped+=1
        cat = f[0]+('/'+f[5] if f[0]=='R' else '')
        e=max(J,K)
        cnt[cat]+=1
        if e>=E: longs.append(l.strip())
        r=e/m
        if r>best[cat][0]: best[cat]=(r,l.strip())
        key=(f[1] if f[0]!='S' or not f[1].startswith('k') else 'Sk', )
        if r>bymod[key][0]: bymod[key]=(r,l.strip())
        if f[0]=='S' and int(f[-1])<=20: t0small.append(l.strip())
print("digits",sum(cnt.values()),"capped",capped,"LONG ENDS",len(longs))
for l in longs[:20]: print("LONG",l)
for c in sorted(cnt): print(f"{c:12s} n={cnt[c]:6d} max end/m={best[c][0]:.3e}  at {best[c][1]}")
print("per modulus (all categories):")
for k in sorted(bymod): print(f"  {k[0]:24s} {bymod[k][0]:.3e}  {bymod[k][1]}")
print("small squares with t0<=20:",len(t0small))
for l in t0small[:10]: print("  ",l)
