# Referee B, PR 100: the quadruple (g,d,Q,t) of every non-unit digit with a long end in elines_1001_1e6.txt.
# Usage: python3 -I quad.py elines.txt
import sys, math
from collections import Counter
sys.path.insert(0, '.')
TABLE = {(3,3):(3,[24,15,9]), (4,4):(2,[28,22,16,10]), (4,8):(2,[30,24,18,10]),
         (7,7):(7,[28,21,21,14,14,7,7,7]), (8,8):(8,[24,24,16,16,16,8,8,8]),
         (9,9):(3,[27,24,21,18,18,15,12,9,9,6]), (9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
CLASSES = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
def in_table(g,d,Q,t):
    if g==4 and Q==6 and t==12: return True
    if (g,d) not in TABLE: return False
    st,bl=TABLE[(g,d)]
    return t%st==0 and Q<=len(bl) and t<=bl[Q-1]
def pairs(m,x,g):
    r=(x**3//g)%m; out=[]
    for Q in range(1,65):
        u=(Q*r)%m
        if u>m//2: u-=m
        if 1<=abs(u)<=300:
            A=(Q*x**3//g-u)//m
            if math.gcd(A,Q)==1: out.append((Q,u))
    return out
seen=set(); cnt=Counter(); bad=[]; nopair=Counter(); multi=0; unit=0; excl=0
for line in open(sys.argv[1]):
    f=line.split()
    if f[0]!='E': continue
    b,x=int(f[1]),int(f[2]); m=b-1
    if (m,x) in seen: continue
    seen.add((m,x))
    g=math.gcd(m,x*x); d=math.gcd(m,x**3)
    if g==1: unit+=1; continue
    if m%5==0 or m%4==2: excl+=1; continue
    P=pairs(m,x,g)
    if len(P)>1: multi+=1
    if not P: nopair[(g,d)]+=1; continue
    for Q,u in P:
        t=abs(u); key=(g,d,Q,t)
        cnt[key]+=1
        if not in_table(*key): bad.append((m,x,g,d,Q,u))
print('distinct digits',len(seen),'unit',unit,'excluded (5|m or m=2 mod 4)',excl,'with several pairs',multi)
print('non-unit, no pair (Q<=64,|u|<=300) by (g,d):',dict(nopair))
print('quadruples found:')
for k,v in sorted(cnt.items()): print('  ',k,v,'in-table' if in_table(*k) else 'OUTSIDE', 'class' if (k[0],k[2],k[3]) in CLASSES else 'nonclass')
print('outside the table:',len(bad))
for z in bad[:200]: print('  OUT',z)
