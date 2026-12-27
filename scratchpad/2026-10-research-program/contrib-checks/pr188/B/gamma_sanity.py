# Referee B, PR 188: float sanity check (not rigorous) of (1)'s inputs Gamma <= 12 b^(1/24), Gamma <= 90 b^(1/80).
import math
P=[p for p in range(2,2000) if all(p%q for q in range(2,int(p**0.5)+1))]
for k,c in ((24,12),(80,90)):
    lg=k/2*math.log(2); used=0
    for p in P:
        f=k*math.log(1+p**-0.5)-math.log(p)
        if f>0: lg+=f; used+=1
    print("k=%d: max Gamma^k/b = %.4e  vs c^k = %.4e  (factors >1: %d)  ok=%s"%(k,math.exp(lg),c**k,used,lg<k*math.log(c)))
