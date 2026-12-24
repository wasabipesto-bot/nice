# Summary rows: b, deepest k, T_k/M_k at k=1..4 and deepest, theta=b(1-c), eps=b(c/((b-4)/(b-1))-1), product-bound distance.
# Sources: W3/pt2/tree_26.txt (full tree), W3/pt2-ref/tree_*_K*.txt and d4_*.txt (referee), W3/tl2q/tl_*.txt (ours).
import sys,re,glob
from fractions import Fraction as F
from math import prod
def M(b,k): return F(prod(range(b-2*k+1,b+1)),b**k)
data={}
def add(b,k,T):
    data.setdefault(b,{})[k]=T
for f in glob.glob('../pt2-ref/tree_*_K*.txt')+glob.glob('../pt2-ref/d4_*.txt'):
    b=None
    for line in open(f):
        if line.startswith('#'): b=int(re.search(r'b=(\d+)',line).group(1))
        p=line.split()
        if p and p[0]=='T' and len(p)==3: add(b,int(p[1]),int(p[2]))
for f in glob.glob('tl_*.txt')+glob.glob('big_*.txt'):
    txt=open(f).read()
    if 'END' not in txt: continue
    b=int(re.search(r'b=(\d+)',txt).group(1))
    for line in txt.splitlines():
        p=line.split()
        if p[0]=='T': add(b,int(p[1]),int(p[2])+int(p[3]))
# full tree of 26 from tree_26.txt: T_13 = sum of children at depth 12
T26={}
s12=0
for line in open('../pt2/tree_26.txt'):
    p=line.split()
    if p[0]=='T':
        i,N,sc=int(p[1]),int(p[4]),int(p[5]); T26[i]=T26.get(i,0)+N
        if i==12: s12+=sc
T26[13]=s12
for k,v in T26.items(): add(26,k,v)
print("| b | q mod 4 | depths | T_k/M_k, k = 1, 2, 3, 4 | deepest k: T_k/M_k | θ_b = b(1 − c_b) | ε_b·b | T_1P_k/M_k at deepest k |")
print("|---|---|---|---|---|---|---|---|")
for b in sorted(data):
    d=data[b]; K=max(d); c=float(d[K]/M(b,K))
    r=", ".join("%.4f"%float(d[k]/M(b,k)) for k in (1,2,3,4) if k in d)
    t1=b-4; PB=F(t1*prod(b-2*i for i in range(1,K)),1)/M(b,K)
    print("| %d | %d | 1–%d | %s | %.4f | %.2f | %+.2f | %.3g |"%(b,(b//2)%4,K,r,c,b*(1-c),b*(c/((b-4)/(b-1))-1),float(PB)))
