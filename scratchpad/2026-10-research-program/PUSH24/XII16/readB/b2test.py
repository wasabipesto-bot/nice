# B' against exact J, K of XII15/exp2/cls_digits_b2.jsonl.gz (all class-relation digits there)
import sys, json, gzip, collections; sys.path.insert(0,'.')
from bprime import classes_of, bprime_bounds
from math import gcd
n=viol=nob=0; worst=(0,''); maxm=0; per=collections.Counter(); five=0
for l in gzip.open(sys.argv[1],'rt'):
    r=json.loads(l); m=r['m']; x=r['x']
    cl=classes_of(m,x)
    if not cl: continue
    best=None
    for (g,Q,t,A) in cl:
        bs=bprime_bounds(m,g,Q,t,A)
        if bs:
            B=min(bs)[0]; best=B if best is None or B<best else best
    n+=1; maxm=max(maxm,m); five+= m%5==0
    if best is None: nob+=1; continue
    for side,v,add in (('J',r['J'],0),('K',r['K'],6)):
        if v>best+add:
            viol+=1; print('VIOL',m,x,side,v,float(best+add))
        q=v/(best+add)
        if q>worst[0]: worst=(float(q),f'{m} {x} {side} {v}')
    per[cl[0][:2]+(abs(cl[0][2]),)]+=1
print('class digits',n,'with 5|m',five,'max m',maxm,'no admissible D',nob,'violations',viol,'max ratio',worst)
print(sorted(per.items()))
