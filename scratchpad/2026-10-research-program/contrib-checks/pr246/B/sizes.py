# exact size table: least integer a with bound < 1/10 at D + 1/p = 10^-a (worst split, u = 3/4, |F| = n)
from fractions import Fraction as Fr
import math
def K(n):
    T=2*(n+1); N=T-1
    return (8*(Fr(3,2)**T-1)*T+4+6*n*n+2*n+1)*Fr(4,3)**N
def unif(n,a): return K(n)*Fr(1,10**a)
def prec(n,a,u=Fr(3,4)):
    T=2*(n+1); N=T-1; x=Fr(1,10**a); c=6*n*n+2*n+1
    E=4*(Fr(3,2)**T-1)*T*x
    d=(4+c)*x
    return E+(1+E)*d/u**N
def least(fn,n):
    a=1
    while not fn(n,a)<Fr(1,10): a+=1
    return a
def log10(q): return math.log10(q.numerator)-math.log10(q.denominator)
for n in (1,2,3,800,1129):
    T=2*(n+1)
    print(n,"log10 K_n=%.3f"%log10(K(n)),"least a uniform",least(unif,n),"precise",least(prec,n),
          "log10 4((3/2)^T-1)=%.3f"%log10(4*(Fr(3,2)**T-1)), "log10 (4/3)^N=%.3f"%log10(Fr(4,3)**(T-1)))
