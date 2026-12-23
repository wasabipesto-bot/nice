# prediction of the (R)-twist adversary for the report's b = 29 configurations: max_a prod_i |m(c_i, a)|,
# m(c, a) = mean_{d<b} e(c d^2/b - a d/(b-1)); plus the null overfit-gain estimate sum_j (b_j - 1)/(4 V0 N)
import cmath
b=29; N=5939393
def e(x): return cmath.exp(2j*cmath.pi*x)
def m(c,a): return abs(sum(e(c*d*d/b - a*d/(b-1)) for d in range(b)))/b
for cs in [(1,),(20,),(6,),(16,),(1,1),(19,4),(14,4),(10,23),(1,1,1),(1,1,1,1)]:
    best=max((eval('*'.join(['1']+['m(%d,a)'%c for c in cs])),a) for a in range(b-1))
    print("c=%s best a=%d pred=%.5f model=%.5f ratio=%.3f"%(cs,best[1],best[0],b**(-len(cs)/2),best[0]*b**(len(cs)/2)))
for k,V0 in ((1,b**-0.5),(2,1/b)):
    print("k=%d null gain estimate 27*28/(4 V0 N) = %.2e (relative %.3f)"%(k,(b-k)*28/(4*V0*N),(b-k)*28/(4*V0*V0*N)))
