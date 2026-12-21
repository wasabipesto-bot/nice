# arith.py: the exponent of (b-2)*prod_{1<=i<L}(b-2i) against b^L and against N_b = |I_b| (exact), primes b.
import math
from fractions import Fraction
u = 0.2
c = 0.5*((1-2*u)*math.log(1-2*u) + 2*u)   # -int_0^{1/5} ln(1-2x) dx
print("c = -int_0^{1/5} ln(1-2x)dx = %.10f ; G(0.4)/2 = %.10f" % (c, (-0.4-0.6*math.log(0.6))/2))
def ilen(x,b):
    l=0
    while x: x//=b; l+=1
    return l
def Nb(b):
    L=(b+3)//5; rb=(b-2)//5+1; top=b**rb
    f=lambda n: ilen(n*n,b)+ilen(n**3,b)
    def first(pred):
        lo,hi=0,top
        while lo<hi:
            m=(lo+hi)//2
            if pred(m): hi=m
            else: lo=m+1
        return lo
    s=first(lambda n:f(n)>=b); e=first(lambda n:f(n)>b)
    return e-s, s, e
def isprime(n): return n>1 and all(n%p for p in range(2,int(n**.5)+1))
print("b  b%5 L  ln(bound/b^L)+c*b  ln(N_b/b^L)   ln(bound/N_b)  -c*b   [ln(bound/N_b)+c*b]/ln b")
for b in [p for p in range(5,400) if isprime(p)]+[1009,10007,100003]:
    L=(b+3)//5
    ub=b-2
    for i in range(1,L): ub*=(b-2*i)
    N,s,e=Nb(b) if b<2000 else (None,None,None)
    lr=math.log(ub)-L*math.log(b)
    if N:
        lnN=math.log(N)-L*math.log(b)
        print(b, b%5, L, "%.4f"%(lr+c*b), "%.4f"%lnN, "%.3f"%(math.log(ub)-math.log(N)), "%.3f"%(-c*b), "%.3f"%((math.log(ub)-math.log(N)+c*b)/math.log(b)))
    else:
        print(b, b%5, L, "%.4f"%(lr+c*b), "-", "-", "%.3f"%(-c*b))
