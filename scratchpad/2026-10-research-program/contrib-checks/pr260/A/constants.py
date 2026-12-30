# Referee A, pull request 260: exact constants from the recorded Lean definitions (integers and fractions only).
# Definitions used (as printed in the Lean sources of C4.57, C4.61, C4.62 and this pull request):
#   cost n f = n*n + 5*n*f + (2n+1)                    (Avoid, CountLaw)
#   Avoid.constant n = (8*((3/2)^(2(n+1)) - 1)*2(n+1) + 4 + cost n n) * (4/3)^(2n+1)
#   Tuple.rateK n = 3n(Avoid.constant n + 1) + 4 n^2 (3^(2(n+1)) + n + 1)
#   Absolute.coarse n a = (2 + 4*3^(2(n+1))) * a
#   Absolute.constant n a = max(rateK n, 10*coarse n a)
#   Taylor.stepSize a M = 2a(M+1);  Taylor.coeff n M = constant n n + (4n+1)*stepSize n M*coarse n n
import sys
from fractions import Fraction as F

def cost(n, f): return n*n + 5*n*f + (2*n + 1)
def avoidK(n): return (8*(F(3, 2)**(2*(n+1)) - 1)*2*(n+1) + 4 + cost(n, n)) * F(4, 3)**(2*n+1)
def rateK(n): return 3*n*(avoidK(n) + 1) + 4*n*n*(3**(2*(n+1)) + n + 1)
def coarse(n, a): return (2 + 4*3**(2*(n+1)))*a
def constant(n, a): return max(rateK(n), 10*coarse(n, a))
def step(a, M): return 2*a*(M+1)
def coeff(n, M): return constant(n, n) + (4*n+1)*step(n, M)*coarse(n, n)

def ndigits_floor_log10(x):
    # floor(log10 x) for a positive Fraction, exactly
    q = x.numerator // x.denominator
    if q >= 1:
        e = len(str(q)) - 1
        return e
    e = 0
    while x < 1:
        x *= 10; e -= 1
    return e

n, M = 800, 4
P = step(n, M)
thr = ((n+1)*P)**2
print("n=800 M=4: P_n =", P, " ((n+1)P_n)^2 =", thr, " equals 41062464000000:", thr == 41062464000000)
C = coarse(n, n); G = constant(n, n); K = coeff(n, M); H = (4*n+1)*P*C
print("C_n digits:", len(str(C)), " floor log10 G_n:", ndigits_floor_log10(F(G)),
      " G_n is rateK:", G == rateK(n), " G_n is 10C_n:", G == 10*C)
print("floor log10 of (4n+1)P_nC_n:", ndigits_floor_log10(F(H)))
e = ndigits_floor_log10(F(K))
print("floor log10 K:", e, " so 10^775 <= K < 10^776:", F(10)**775 <= K < F(10)**776)
# leading digits of K and of the ratio H/K
s = str(K.numerator // K.denominator)
print("K = %s.%s e%d" % (s[0], s[1:6], len(s)-1), " share of (4n+1)P_nC_n in K: %.6f" % float(F(H)/K))
# content: the trivial bound on |J e^(theta delta_i)(e^(theta Z)-1)| is E*e*|t|P_n/p (|v|+|u|<=1), and Small
# gives |t|P_n/p <= 1/(n+1); the Lean bound E*K(1+|t|D)/b has content only if K/b < e/(n+1), b > K(n+1)/e > K(n+1)/3
print("content needs b > K(n+1)/e; floor log10 of K(n+1)/3:", ndigits_floor_log10(K*(n+1)/3))
# small n, M = 4: the coefficient and which term dominates
for nn in (1, 2, 3, 9, 10):
    k = coeff(nn, 4)
    print("n=%d M=4: coeff = %.6e, G_n=%s, (4n+1)P_nC_n share %.4f" % (
        nn, float(k), "rateK" if constant(nn, nn) == rateK(nn) else "10C", float(F((4*nn+1)*step(nn, 4)*coarse(nn, nn))/k)))
# monotonicity in the arity used by coeff_le: for every a <= n the slot term is at most coeff (n = 1..12, M = 0, 4)
ok = all(constant(nn, a) + (4*nn+1)*step(a, Mv)*coarse(nn, a) <= coeff(nn, Mv)
         for nn in range(0, 13) for a in range(0, nn+1) for Mv in (0, 4, F(1, 2)))
print("coeff_le on n<=12, a<=n, M in {0,1/2,4}:", ok)
