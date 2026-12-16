"""e6: sizes of the long ends (m/10 cut, bases to 1e6): end vs m/g, and (end - m/(2g'))/sqrt(m) by class."""
from math import gcd, sqrt
from collections import defaultdict
F='/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII11/data/elines_1001_1e6.txt'
R=defaultdict(list)
for ln in open(F):
    _,b,x,s,e=ln.split(); m=int(b)-1;x=int(x);e=int(e); g=gcd(x*x,m)
    R[(g,s)].append((e/(m/g),(e-m/8)/sqrt(m) if g==4 else (e-m/9)/sqrt(m),m,x,e))
for k,v in sorted(R.items()):
    a=sorted(t[0] for t in v); c=sorted(t[1] for t in v)
    big=[t for t in v if t[2]>=500000]; cb=sorted(t[1] for t in big)
    print(k,len(v),'end/(m/g) max %.3f'%a[-1],'(end-m/8 or m/9)/sqrt(m): min %.2f max %.2f'%(c[0],c[-1]), ' m>=5e5: max %.2f'%(cb[-1] if cb else 0))
