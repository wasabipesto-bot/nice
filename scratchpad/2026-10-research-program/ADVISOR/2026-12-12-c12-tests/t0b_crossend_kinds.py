"""T0b: cross-end repeats split by kind (low square/cube vs forced high square/cube) for CAND words in [lo,hi];
also the same for ALL end-passing pairs (a,c,u) in a few bases, not only the digit-sum survivors."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t0_crossend import high_forced
from lib import J_seq
lo,hi=int(sys.argv[1]),int(sys.argv[2])
mins={}
n=0
for line in open(sys.argv[3]):
    _,b,a,c,u,v=line.split(); b,a,c,u,v=map(int,(b,a,c,u,v))
    if not(lo<=b<=hi) or u<8: continue
    S,C=J_seq(b,c,v+1); S=set(S[:v]); C=set(C[:v]); hs,hc=high_forced(b,a,u); hs=set(hs); hc=set(hc)
    k=dict(SS=len(S&hs),SC=len(S&hc),CS=len(C&hs),CC=len(C&hc))
    n+=1
    for x,y in k.items(): mins[x]=min(mins.get(x,10**9),y)
    if n<=12: print(b,a,c,u,v,k)
print("words",n,"min per kind (low-high: S=square C=cube)",mins)
