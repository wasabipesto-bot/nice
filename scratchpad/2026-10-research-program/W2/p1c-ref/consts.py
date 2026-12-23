"""Referee recomputation of the constants of Corollary 6 (W2/P1-COMPOSITE.md 5.3)."""
import math
from fractions import Fraction as Fr
# (c) H bound
print("sqrt(5/3) =", math.sqrt(5/3))
# (d) convexity slope
sl = -math.log(0.6)/0.4
print("-ln0.6/0.4 =", sl, " /5 =", sl/5)
# (e) prime sum p>=5 of p^-1.5 below 2e5 + tail
N = 200000
sieve = bytearray([1])*(N); sieve[0]=sieve[1]=0
for i in range(2,int(N**0.5)+1):
    if sieve[i]: sieve[i*i::i]=bytearray(len(sieve[i*i::i]))
ps=[i for i in range(5,N) if sieve[i]]
s=math.fsum(p**-1.5 for p in ps)
tail = 2/math.sqrt(N-1)
print("sum_{5<=p<2e5} p^-1.5 =", s, " tail <=", tail, " total <=", s+tail)
print("1 + 3^1.5*(that) =", 1+3**1.5*(s+tail))
# (f) S
def lg(j, b=None):
    a = 0.2555*(j-1)
    if b is not None: a = min(a, 1.27707*j*(j-1)/b)
    return a
def term(j, b=None):
    a = lg(j, b)
    if j <= 2: return j*math.exp(a)
    return j*(math.exp(a+(1-j/2)*math.log(2)) + 2.6*math.exp(a-(j/2)*math.log(3)))
S = math.fsum(term(j) for j in range(3,5001))
S2 = math.fsum(term(j) for j in range(3,20001))
print("S (to 5000) =", S, " (to 20000) =", S2, " ratio e^0.2555/sqrt2 =", math.exp(0.2555)/math.sqrt(2))
print("2*(10/3)*(1+2e^.2555+S) =", 20/3*(1+2*math.exp(0.2555)+S))
C400 = 20/3*math.fsum(term(j,400) for j in range(1,20001))
print("C(400) =", C400, " 1.2910*(1+180/400)=",1.2910*(1+180/400), " at 401:",1.2910*(1+180/401))
# (g)
c = 0.5*(0.4+0.6*math.log(0.6))
print("c =", c, " 6/5*|ln0.6| =", 1.2*abs(math.log(0.6)))
print("ln2.55+0.613 =", math.log(2.55)+0.613, " ln1.871+0.613 =", math.log(1.871)+0.613)
# check ∫_0^{1/5} ln(1-2x) dx numerically
n=200000; I=math.fsum(math.log(1-2*(i+0.5)/(5*n)) for i in range(n))/(5*n)
print("integral =", I)
