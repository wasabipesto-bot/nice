# Referee A, PR 102: completeness of choices.txt against the input table (own enumeration).
import sys
from math import gcd
CH = sys.argv[1]
M = 16_000_000
# input table, transcribed from the PROOF.md head (rows g,d,step,bounds at Q=1,2,...)
T = {(3,3):(3,[24,15,9]),(4,4):(2,[28,22,16,10]),(4,8):(2,[30,24,18,10]),
     (7,7):(7,[28,21,21,14,14,7,7,7]),(8,8):(8,[24,24,16,16,16,8,8,8]),
     (9,9):(3,[27,24,21,18,18,15,12,9,9,6]),(9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
ELEVEN = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
RES = {(3,1,6),(4,1,6),(9,4,3)}
quads = []
for (g,d),(st,bd) in T.items():
    for Q,b in enumerate(bd,1):
        for t in range(st,b+1,st):
            quads.append((g,d,Q,t))
    if g==4: quads.append((g,d,6,12))
assert len(set(quads))==len(quads)
triples = {(g,Q,t) for g,d,Q,t in quads}
print("quadruples",len(quads),"triples",len(triples),"triples outside eleven",len(triples-ELEVEN))
print("eleven all present:", ELEVEN<=triples, " residuals present:", RES<=triples)
rows = [tuple(map(int,l.split())) for l in open(CH) if l.strip()]
keys = [r[:4] for r in rows]
assert len(set(keys))==len(keys), "duplicate rows"
need=set(); div=[]; per={}
for g,d,Q,t in quads:
    st=T[g,d][0]
    k=(g,d)
    per.setdefault(k,[0,0,0,0,0])
    per[k][0]+=1
    if (g,Q,t) in ELEVEN: per[k][1]+=1; continue
    if (g,Q,t) in RES: per[k][2]+=1; continue
    if t % gcd(g,Q*st): per[k][3]+=1; div.append((g,d,Q,t)); continue
    per[k][4]+=1; need.add((g,d,Q,t))
print("per row (inputs incl eleven, eleven, residual, divisibility, need a choice):")
for k,v in per.items(): print(" ",k,v, "inputs excl eleven =",v[0]-v[1])
print("need",len(need),"choices",len(keys))
print("missing from choices:",sorted(need-set(keys)))
print("extra in choices:",sorted(set(keys)-need))
print("divisibility eliminated:",div)
