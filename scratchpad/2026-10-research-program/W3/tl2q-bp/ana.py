# ana.py (tl2q-bp): reads bal_<b>_<K>.txt (output of bal.c), prints per depth: T_j/M_j (check), and for each
# statistic (|u0-u1|, I_2, I_3): tree mean, model mean, tree share above the model's 99% and 99.9% quantiles.
# Then the D lines: descendants at depth K of depth-J0 nodes, mean ratio by bins of |u0-u1| and of I_2.
import sys
from fractions import Fraction
def parse(fn):
    T={};HT={};HM={};D=[]
    for line in open(fn):
        f=line.split()
        if not f: continue
        if f[0]=='T': T[int(f[1])]=int(f[2])
        elif f[0]=='HT': HT[(int(f[1]),int(f[2]))]={int(a):int(c) for a,c in (x.split(':') for x in f[3:])}
        elif f[0]=='HM': HM[(int(f[1]),int(f[2]))]={int(a):int(c) for a,c in (x.split(':') for x in f[4:])}
        elif f[0]=='D': D.append(tuple(map(int,f[1:])))
    return T,HT,HM,D
def M(b,j):
    p=Fraction(1)
    for t in range(2*j): p*=Fraction(b-t,b)
    return p*b**j
def quant(h,qq):
    n=sum(h.values()); c=0
    for v in sorted(h):
        c+=h[v]
        if c>=qq*n: return v
def mean(h): n=sum(h.values()); return sum(v*c for v,c in h.items())/n
def share_ge(h,x): n=sum(h.values()); return sum(c for v,c in h.items() if v>x)/n
fn=sys.argv[1]; b=int(sys.argv[2])
T,HT,HM,D=parse(fn)
names=['|u0-u1|','I_2','I_3']
for j in sorted(T):
    if j==0: continue
    r=float(Fraction(T[j])/M(b,j))
    out=[f"j={j:2d} T={T[j]:>10d} T/M={r:.4f}"]
    for k in range(3):
        ht,hm=HT[(j,k)],HM[(j,k)]
        q99=quant(hm,0.99); q999=quant(hm,0.999)
        out.append(f"{names[k]}: mean {mean(ht):.2f}/{mean(hm):.2f} >q99({q99}) {share_ge(ht,q99):.4f}/{share_ge(hm,q99):.4f} >q999({q999}) {share_ge(ht,q999):.5f}/{share_ge(hm,q999):.5f}")
    print(" | ".join(out))
if D:
    tot=sum(x[3] for x in D); n=len(D); avg=tot/n
    print(f"D: {n} nodes at depth J0, mean descendants {avg:.2f}, max/mean {max(x[3] for x in D)/avg:.2f}, share with 0 descendants {sum(1 for x in D if x[3]==0)/n:.3f}")
    for k,name in ((0,'|u0-u1|'),(1,'I_2'),(2,'I_3')):
        bins={}
        for x in D: bins.setdefault(x[k],[]).append(x[3])
        print("  by "+name+": "+", ".join(f"{v}:{len(l)}n {sum(l)/len(l)/avg:.2f}" for v,l in sorted(bins.items())))
