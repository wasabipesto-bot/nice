# Ratios S_r = count_r / (|A_b| * sum_{P_r} nu(R, A)) from the referee's own counts (c1count), nu by the closed form
# nu(R, A) = [n_e!/(2^r (n_e-2r)!)] (b-r-|A|)_(n_e-2r) / b^(n_e), |A| = 2; |P_1| = 2m(m-1), |P_2| = m(m-1), m = b/2.
# Also the constants of Theorem P16.  Usage: python3 -I ratios_ref.py
from fractions import Fraction as Fr
from math import factorial


def ff(x, k):
    p = 1
    for i in range(k):
        p *= x - i
    return p


def nu(b, r, a=2):
    L = -(-b // 5)
    ne = b - L
    return Fr(factorial(ne), 2 ** r * factorial(ne - 2 * r)) * Fr(ff(b - r - a, ne - 2 * r), b ** ne)


for b, nA, c1, c2 in ((8, 2, 1, 0), (32, 150656514, 4717, 3038)):
    m = b // 2
    s1 = Fr(c1) / (nA * 2 * m * (m - 1) * nu(b, 1))
    s2 = Fr(c2) / (nA * m * (m - 1) * nu(b, 2))
    print("b=%d S1=%.4f S2=%.4f 10*S1+8*S2=%.3f" % (b, float(s1), float(s2), float(10 * s1 + 8 * s2)))

k0, k1, k2 = Fr(4, 25), Fr(64, 125), Fr(256, 625)
print("limit constants: 4/25+64/125+256/625 =", k0 + k1 + k2, "=", float(k0 + k1 + k2))
print("C1*64/125 + C2*256/625 < 96/25  <=>  10 C1 + 8 C2 < 75 :", k1 * Fr(625, 32), k2 * Fr(625, 32), Fr(96, 25) * Fr(625, 32))
print("C1=C2=C bound:", Fr(96, 25) / (k1 + k2), " C2=1 -> C1 <", (Fr(75) - 8) / 10, " C1=1 -> C2 <", Fr(75 - 10, 8))
