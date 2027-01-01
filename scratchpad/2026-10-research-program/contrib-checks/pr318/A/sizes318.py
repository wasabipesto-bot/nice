# Referee A, PR 318: constants and size at the smallest admissible point (exact rationals and interval bounds).
from fractions import Fraction as Q
from math import log10, isqrt
PI_LO, PI_HI = Q(314159265358979, 10**14), Q(314159265358980, 10**14)
def sq_lo(x):   # lower bound of sqrt(x) for rational x > 0, 10^-12 grid
    s = isqrt(int(x*10**24)); return Q(s, 10**12)
def sq_hi(x): return sq_lo(x)+Q(1, 10**12)
A_lo, A_hi = 64+36*PI_LO**2, 64+36*PI_HI**2            # prepared_test (C4.88)
D_lo, D_hi = 32+40*PI_LO+36*PI_LO**2, 32+40*PI_HI+36*PI_HI**2   # translation (316)
C_lo, C_hi = 16*PI_LO**2+1024*PI_LO+837, 16*PI_HI**2+1024*PI_HI+837   # translated_test (314)
# sum of the two linear constants is 96 + 40 pi + 72 pi^2 identically:
for p in (PI_LO, PI_HI, Q(3), Q(22, 7)):
    assert (64+36*p**2)+(32+40*p+36*p**2) == 96+40*p+72*p**2
C0_lo, C0_hi = A_lo+D_lo+sq_lo(C_lo), A_hi+D_hi+sq_hi(C_hi)
print("A = 64+36pi^2 in", float(A_lo), float(A_hi))
print("D = 32+40pi+36pi^2 in", float(D_lo), float(D_hi))
print("C = 16pi^2+1024pi+837 in", float(C_lo), float(C_hi), "; sqrt(C) in", float(sq_lo(C_lo)), float(sq_hi(C_hi)))
print("C0 in [", float(C0_lo), ",", float(C0_hi), "]")
# smallest admissible point: c = 1/5, gamma = 100/50001, i = d = 50001, b = 500010
c, g, i, d, b = Q(1, 5), Q(100, 50001), 50001, 50001, 500010
assert 100*g < min(c, 1-4*c)
assert -(-100//1) and (Q(100)/g) == 50001 and 50001 <= i <= d <= b//10
assert g*i == 100
# any admissible point: gamma < 1/500 (max of min(c,1-4c) is 1/5), i >= ceil(100/gamma) >= 50001, b >= 10*i
print("gamma*i =", g*i, "; exponent -gamma*i/2 =", -g*i/2)
lg = log10(float(C0_hi)) - 50*log10(b)
print("bound at the smallest point: C0 * 500010^(-50) ~ 10^%.3f" % lg)
# root_loss at that point: sqrt(C b^-300) = sqrt(C) b^-150 vs sqrt(C) b^-50
print("root term before relaxation: sqrt(C)*b^(-3*gamma*i/2) ~ 10^%.3f" % (log10(float(sq_hi(C_hi)))-150*log10(b)))
# trivial bound is 2 (|U|<=1, |f|<=2): C0 * b^(-gamma i/2) < 2 iff b^(gamma i/2) > C0/2;
# with gamma*i >= 100 this holds for every b >= 2 since 2^50 > 500:
assert Q(2)**50 > C0_hi/2
print("C0/2 < 2^50: the bound is below the trivial bound 2 at every admissible point (gamma*i >= 100, b >= 2)")
