# Check of the referee's Lemma Z (W3/TL-2Q-REFEREE.md §2): (1) every pair of the 2k letters collides with
# probability < 6/b, by enumeration of N mod b^k (small b, k); (2) the bounds 1 - 6k(2k-1)/b <= T_k/b^k and
# 1 - 12k^2/b <= T_k/M_k <= (1 - 2k^2/b)^(-1) (2k^2 < b) against every exact T_k in W3/tl2q (summ.py's data).
from fractions import Fraction as F
from math import prod
import itertools
print("(1) pair collision probabilities, max over pairs, times b")
for b,k in ((10,3),(14,4),(22,3),(26,3),(34,3)):
    pairs={}
    n=b**k
    for N in range(n):
        s=N*N%n; c=N*s%n
        L=[(s//b**i)%b for i in range(k)]+[(c//b**i)%b for i in range(k)]
        for x,y in itertools.combinations(range(2*k),2):
            if L[x]==L[y]: pairs[(x,y)]=pairs.get((x,y),0)+1
    mx=max(pairs.values())
    worst=[p for p,v in pairs.items() if v==mx]
    print(" b=%d k=%d: max_pair Pr*b = %.4f (pair %s; positions 0..k-1 square, k..2k-1 cube); all < 6: %s"%(b,k,mx*b/n,worst[0],mx*b/n<6))
exec(open('summ.py').read().split('print("| b |')[0])
bad=0;tested=0;tight=[]
for b in sorted(data):
    for k,T in data[b].items():
        tested+=1
        r=F(T,b**k); m=M(b,k)/b**k; ratio=F(T)/M(b,k)
        lo1=1-F(6*k*(2*k-1),b); lo2=1-F(12*k*k,b)
        ok=r>=lo1 and ratio>=lo2
        if 2*k*k<b: ok=ok and ratio<=1/(1-F(2*k*k,b))
        if not ok: bad+=1; print("VIOLATION",b,k)
        if 2*k*k<b: tight.append((float(ratio-lo2),float(1/(1-F(2*k*k,b))-ratio),b,k))
print("(2) %d (b,k) pairs tested, %d violations"%(tested,bad))
tight.sort(); print(" smallest lower margin:",tight[0]); 
print(" smallest upper margin:",min(tight,key=lambda t:t[1]))
