import json, sys
from fractions import Fraction as Fr
meta = json.load(open(sys.argv[2])); idx = {(d['m'], d['x']): d for d in meta}
out=[]
for line in open(sys.argv[1]):
    f=line.split(); m,x,J,K,rl,rh=map(int,f[:6]); d=idx[(m,x)]
    Bs=[(Fr(B),D,c) for B,D,c in d['B'] if B!='None']
    if not Bs: print("NOBOUND", d['label'], m, x, d['rels'], J, K, rl, rh); continue
    B,D,c=min(Bs)
    sl=min(B-J, B+6-K, B-(rl if rl>=0 else 0), B-(rh if rh>=0 else 0))
    out.append((float(sl), d['label'], m, x, [(g,Q,t) for g,Q,t,A in d['rels']], J, K, rl, rh, float(B), D, c, m//10))
out.sort()
for o in out[:25]: print("slack %.1f"%o[0], *o[1:])
