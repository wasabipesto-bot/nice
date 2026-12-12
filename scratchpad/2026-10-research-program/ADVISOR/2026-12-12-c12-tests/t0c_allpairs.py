"""T0c: every end-passing word (a != c, u <= K(a), v = L-u <= J(c), u >= 8), WITHOUT the digit-sum congruence,
in bases lo..hi (step st): minimum number of cross-end repeats (low 2v digits vs forced leading digits)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t0_crossend import high_forced
from lib import J, K, J_seq
lo,hi,st=map(int,sys.argv[1:4])
gmin=None; words=0
for b in range(lo,hi+1,st):
    if b%5==1: continue
    L=-(-b//5)
    Jc=[J(b,c,L) for c in range(b)]; Ka=[0]+[K(b,a,L) for a in range(1,b)]
    mJ=max(Jc)
    for a in range(1,b):
        if Ka[a]+mJ<L: continue
        for c in range(b):
            if c==a or Ka[a]+Jc[c]<L: continue
            S,C=J_seq(b,c,Jc[c]+1)
            for u in range(max(8,L-Jc[c]),min(Ka[a],L-1)+1):
                v=L-u; low=set(S[:v])|set(C[:v]); hs,hc=high_forced(b,a,u)
                r=len(low&(set(hs)|set(hc))); words+=1
                if gmin is None or r<gmin[0]: gmin=(r,b,a,c,u,v)
                if r<=3: print("few",b,a,c,u,v,r,flush=True)
print("bases",lo,hi,st,"end-passing words",words,"min cross repeats (r,b,a,c,u,v)",gmin)
