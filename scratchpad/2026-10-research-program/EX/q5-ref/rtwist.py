# For each b: max over c (unit) and a in [0,b-2] of |mean_{d<b} e(c d^2/b - a d/(b-1))|, vs b^(-1/2)
import cmath, sys
def e(x): return cmath.exp(2j*cmath.pi*x)
for b in (13,17,29,37,53):
    best=(0,None)
    for c in range(1,b):
        for a in range(b-1):
            v=abs(sum(e(c*d*d/b - a*d/(b-1)) for d in range(b)))/b
            if v>best[0]: best=(v,(c,a))
    # also per c the best a, for the report's c values
    print(b, "b^-1/2=%.5f"%(b**-0.5), "max=%.5f"%best[0], "at (c,a)=",best[1], "ratio=%.3f"%(best[0]*b**0.5))
