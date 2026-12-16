# Referee B, PR 58: exact (Fraction / integer) checks of the explicit scalar inequalities of §§1-4, 6 that I re-derived.
from fractions import Fraction as F
from math import isqrt
def ceil(a): return -((-a.numerator) // a.denominator)
for i in (23, 24, 25, 57, 58):
    m = 3 << i; b = m + 1; L = -(-b // 5); E = ceil(F(84, 1000) * m); E2 = ceil(F(116, 1000) * m)
    T = (E - 5) // 2
    print("i", i, "L+1-E-E2 =", L + 1 - E - E2, "| T/m >= .04199:", F(T, m) >= F(4199, 100000),
          "| 2b/T < 47.7:", F(2 * b, T) < F(477, 10), float(F(2 * b, T)),
          "| m/12+4 < E:", m // 12 + 4 < E, "| m/16+4<E", m // 16 + 4 < E)
    # §4.2 windows at i = 23
    for d, D, rmax in ((1, 12, 384), (8, 3, 384)):
        M = m // (d * D); P = M // 4; q = 4 * d * rmax
        print("   d", d, "3P+2qD <= E-6:", 3 * P + 2 * q * D <= E - 6, 3 * P + 2 * q * D, E - 6)
    P = m // 24; q = 4 * 3 * 128
    print("   d 3  2P+2qD <= E-6:", 2 * P + 2 * q * 2 <= E - 6, 2 * P + 2 * q * 2, E - 6)
    print("   (6) integer test 7.1*3*444000*2*4 <= m:", F(71, 10) * 3 * 444000 * 8 <= m, " m/24+16 <= E-6:", m // 24 + 16 <= E - 6)
# inversion constants (§3, §4.1): m*theta <= r^(3/4)/(3.14*.04199*sqrt(gamma)); bound with crude rational upper bounds
import math
for r, g, claim in ((3, .0442, 83), (1, .0626, 31), (384, .0442, 6300 / 2), (128, .0626, 2310 / 2)):
    v = r ** .75 / (3.14 * .04199 * math.sqrt(g))
    print("r", r, "gamma", g, "bound", round(v, 3), "claimed", claim, "ok" if v <= claim else "FAIL")
print("(6): 16*beta*3*4*2310 =", 16 * 3 * 4 * 2310, "(*beta=1+1/m) < 444000")
# §6.1 at d=3,q=1,|t|=3
d0 = (F(3) - F(115, 1000) * 9) / 2
print("§6.1 main term", d0, float(d0), "< .983:", d0 < F(983, 1000), " +v:", float(d0 + F(31, 100000)), "< .9837")
print("§6.3 M lower bound", .004 - (1 / (3.14 * 3000 * .04)) ** 2 - 1 / (3.14 ** 2 * .004 * .04 * 3000 ** 2))
print("§6.3 (16^2*81+27*29^2)*3000^3 < 2^55:", (16 ** 2 * 81 + 27 * 29 ** 2) * 3000 ** 3 < 2 ** 55)
print("§6.3 final at P=2^55:", (F(1, 10000) * 2 ** 55 - 1) / 2 ** 55 * (F(4, 100) * 2 ** 55 - 1) / 2 ** 55 * F(3, 1000) * isqrt(2 ** 55))
