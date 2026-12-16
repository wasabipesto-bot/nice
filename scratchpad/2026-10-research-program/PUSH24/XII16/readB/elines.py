# B' against the exact long ends of XII11/data/elines_1001_1e6.txt (format: E b x J|K end)
import sys; sys.path.insert(0,'.')
from bprime import classes_of, bprime_bounds
from math import gcd
tot=viol=nocls=unit=0; worst=(0,None); nb=0
for l in open(sys.argv[1]):
    p=l.split()
    if p[0]!='E': continue
    b=int(p[1]); x=int(p[2]); side=p[3]; e=int(p[4]); m=b-1
    if gcd(x,m)==1: unit+=1; continue
    cl=classes_of(m,x)
    if not cl: nocls+=1; continue
    tot+=1
    best=None
    for (g,Q,t,A) in cl:
        bs=bprime_bounds(m,g,Q,t,A)
        if bs:
            B=min(bs)[0]+(6 if side=='K' else 0)
            best=B if best is None or B<best else best
    if best is None: nb+=1; continue
    if e>best:
        viol+=1; print('VIOL',l.strip(),float(best))
    r=e/best
    if r>worst[0]: worst=(float(r),l.strip())
print('records',tot,'unit',unit,'noclass',nocls,'nobound',nb,'violations',viol,'max end/bound',worst)
