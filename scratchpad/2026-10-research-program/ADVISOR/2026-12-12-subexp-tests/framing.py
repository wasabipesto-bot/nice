import math
def rng(b):
    # n with len(n^2)+len(n^3)==b
    def ln(x):
        c=0
        while x: x//=b; c+=1
        return c
    lo=None; hi=None
    # binary search over n: total length is monotone
    def tot(n): return ln(n*n)+ln(n**3)
    a,z=1,1
    while tot(z)<b: z*=2
    # first n with tot>=b
    l,h=1,z
    while l<h:
        m=(l+h)//2
        if tot(m)>=b: h=m
        else: l=m+1
    if tot(l)!=b: return None
    s=l; h=z*2
    while tot(h)<=b: h*=2
    l=s
    while l<h:
        m=(l+h+1)//2
        if tot(m)<=b: l=m
        else: h=m-1
    return s,l
import sys
for b in [int(a) for a in sys.argv[1:]]:
    r=rng(b)
    if not r: print(b,'no range'); continue
    s,e=r; N=e-s+1
    L=len(str(1)) 
    L=0;x=e
    while x: x//=b; L+=1
    lp=sum(math.log10(1-i/b) for i in range(b))
    print(f"b={b} L={L} log10N={math.log10(N):.2f} log10 b^(L/2)={L/2*math.log10(b):.2f} log10 E[nice]={math.log10(N)+lp:.2f} log10 P(2L distinct)={sum(math.log10(1-i/b) for i in range(2*L)):.2f}")
