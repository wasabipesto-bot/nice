# Referee C (pr104): the size conditions of three-residuals §4 at the smallest admissible m, exact rationals,
# and the thresholds of the whole-base families against the forced ranges (integer arithmetic).
from fractions import Fraction as F
from math import isqrt
M = 16_000_000
def ceil_sqrt_gt(n):  # least integer H with H*H > n  (H^2 >= U > n means H >= this when U > n)
    r = isqrt(n)
    return r + 1
out = []
# (3,1,6): U = m/3 > M/3, U composite prime to 30, D least prime >= 7, H = U/D >= sqrt(U)
Umin = M // 3  # U > 5,333,333.33 -> U >= 5,333,334
Hmin = isqrt(Umin + 0) + (0 if isqrt(Umin) ** 2 >= Umin else 1)
out.append(("(3,1,6) U >= ", M // 3 + 1, "H >= ", isqrt(M // 3 + 1 - 1) + 1))
for name, G, q, h, Ulow in [("(3,1,6)", 3, 1, 6, M // 3 + 1), ("(9,4,3)", 9, 4, 3, M // 9 + 1),
                            ("(4,1,6) j=0", 4, 1, 6, M // 4 + 1), ("(4,1,6) j=1", 8, 1, 3, M // 8 + 1)]:
    c = 4 * h + 1
    H = isqrt(Ulow - 1) + 1          # H*H >= U >= Ulow  =>  H >= ceil(sqrt(Ulow))
    lhs = F(1, 7) + F(6 * c * q, H)
    rhs = F(49 * G, 500)
    out.append((name, "c", c, "Hmin", H, "2(c+2)^2", 2 * (c + 2) ** 2, "ok", 2 * (c + 2) ** 2 <= H,
                "(3):", float(lhs), "<", float(rhs), lhs < rhs))
# (4,1,6) j>=2, H >= 450 with D >= 2
c = 13
lhs = F(1, 2) + F(6 * c, 450); out.append(("(4,1,6) j>=2 H>=450", float(lhs), "<", float(F(392, 500)), lhs < F(392, 500), 2 * (c + 2) ** 2))
# §3: H <= 449, R = 2^(j-1) with 8RH > M
Rmin = F(M, 8 * 449); out.append(("§3 R >", float(Rmin), "R>=144", Rmin >= 144))
# end dictionary at m = M+1
m = M + 1
E = -(-m // 10); W = -(-49 * m // 500)
out.append(("ceil(m/10)", E, "ceil(49m/500)+5", W + 5, "gap", E - (W + 5)))
# whole-base forced ranges
out.append(("3P: P >", F(M, 3), "4P: P >", F(M, 4), "8P: P >", F(M, 8), "9P: P >", float(F(M, 9))))
out.append(("2^i: 2^23", 2 ** 23, "2^24", 2 ** 24, "2^29", 2 ** 29, "2^30", 2 ** 30))
out.append(("100 bound", 27 * 108 * (57 ** 2 + 9 * 14 ** 2), "< M", 27 * 108 * (57 ** 2 + 9 * 14 ** 2) < M))
out.append(("C12.60 h<=9", 2048 * (9 ** 2 + 2) ** 2))
for o in out: print(*o)
