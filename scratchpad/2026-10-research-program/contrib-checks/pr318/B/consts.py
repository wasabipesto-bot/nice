# Referee B, PR 318: the constant C0 and the size of the bound at the smallest admissible point (exact bounds).
from fractions import Fraction as Q
from math import isqrt, log10
lo, hi = Q(314159265358979, 10**14), Q(314159265358980, 10**14)   # pi in [lo, hi]
def sqrt_bounds(x, k=30):  # rational bounds for sqrt(x), x > 0 rational
    s = 10**k
    a = isqrt(int(x * s * s)); return Q(a, s), Q(a + 1, s)
A_lo, A_hi = 64 + 36*lo**2, 64 + 36*hi**2
D_lo, D_hi = 32 + 40*lo + 36*lo**2, 32 + 40*hi + 36*hi**2
S_lo = sqrt_bounds(16*lo**2 + 1024*lo + 837)[0]; S_hi = sqrt_bounds(16*hi**2 + 1024*hi + 837)[1]
C_lo, C_hi = A_lo + D_lo + S_lo, A_hi + D_hi + S_hi
assert A_lo + D_lo == 96 + 40*lo + 72*lo**2 and A_hi + D_hi == 96 + 40*hi + 72*hi**2
print("64+36pi^2 in [%.9f, %.9f]" % (A_lo, A_hi))
print("32+40pi+36pi^2 in [%.9f, %.9f]" % (D_lo, D_hi))
print("sqrt(16pi^2+1024pi+837) in [%.9f, %.9f]" % (S_lo, S_hi))
print("C0 = 96+40pi+72pi^2+sqrt(...) in [%.9f, %.9f]" % (C_lo, C_hi))
# smallest admissible point: 100*gamma < min(c,1-4c) <= 1/5 => gamma < 1/500 => ceil(100/gamma) >= 50001
# admissible: c = 1/5, gamma = 100/50001 (100*gamma = 10000/50001 < 1/5), i = d = 50001, b = 500010, gamma*i = 100
c, g = Q(1,5), Q(100,50001)
assert 100*g < min(c, 1-4*c) and -(-100//g) == 50001 and 500010//10 == 50001 and g*50001 == 100
print("smallest point b=500010, i=d=50001, gamma*i=100: bound = C0 * b^(-50), log10 in [%.4f, %.4f]"
      % (log10(float(C_lo)) - 50*log10(500010), log10(float(C_hi)) - 50*log10(500010)))
# at gamma*i = 100 exactly and general b: bound < 2 (the trivial bound) iff b^50 > C0/2
b = 2
while b**50 * 2 <= C_hi: b += 1
print("C0*b^(-50) < 2 from b = %d (for gamma*i = 100; the range starts at 500010)" % b)
print("end statement exponents: (64+36pi^2)b^(-x/2) + (32+40pi+36pi^2)b^(-x) + sqrt(C)b^(-3x/2) <= C0 b^(-x/2) needs b >= 1, x >= 0")
