# arith2.py: tree bound against N_b and against the digit-sum estimate |A_b| ~ N_b * s_b/(b-1)
# (s_b = #{x mod b-1 : x^2 + x^3 = b(b-1)/2 mod b-1}); primes b admissible (b%4==1, b%5!=1).
import math
def isprime(n): return n>1 and all(n%p for p in range(2,int(n**.5)+1))
def ilen(x,b):
    l=0
    while x: x//=b; l+=1
    return l
def Nb(b):
    rb=(b-2)//5+1; top=b**rb
    f=lambda n: ilen(n*n,b)+ilen(n**3,b)
    def first(pred):
        lo,hi=0,top
        while lo<hi:
            m=(lo+hi)//2
            if pred(m): hi=m
            else: lo=m+1
        return lo
    return first(lambda n:f(n)>b)-first(lambda n:f(n)>=b)
first=None
for b in range(5,1200):
    if not isprime(b) or b%4!=1 or b%5==1: continue
    L=(b+3)//5; ub=b-2
    for i in range(1,L): ub*=(b-2*i)
    N=Nb(b); m=b-1; t=(b*(b-1)//2)%m
    s=sum(1 for x in range(m) if (x*x+x**3)%m==t)
    A=N*s/m
    flagN = ub<N; flagA = ub<A
    if b<200 or (flagA and first is None): print(b, "bound/N_b=%.3g"%(ub/N), "bound/A_b(est)=%.3g"%(ub/A))
    if flagA and first is None: first=b
print("first admissible prime with bound < |A_b| estimate:", first)
