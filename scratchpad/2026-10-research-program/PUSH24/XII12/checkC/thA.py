# Reading C: rigorous re-evaluation of Theorem A's constants (exact rationals).
from fractions import Fraction as Fr
from math import isqrt
import sys

PI_LO, PI_HI = Fr(314159265, 10**8), Fr(314159266, 10**8)
def sin_lo(y):  # lower bound of sin y for 0<y<1 (y a Fraction lower bound of angle)
    return y - y**3 / 6
def sqrt_lo(n):  # rational lower bound of sqrt(n), n integer
    return Fr(isqrt(n * 10**12), 10**6)

def check(M0, J0=500, Z0=650, verbose=True):
    alpha = (Fr(17, 100) - Fr(65, M0)) / 36
    nu = Fr(39, 200) - Fr(2, M0)
    g = 9 * nu * alpha**2 * sqrt_lo(M0)
    small = Fr(1645, 1000) / (nu * Z0)**2
    a = alpha * M0           # a >= alpha*M
    B = 9 * a**2             # B >= 9a^2
    s1 = sin_lo(PI_LO * (J0 + 1) / M0)
    s3 = sin_lo(3 * PI_LO * (J0 + 1) / M0)
    A1 = (((a + Fr(1, 2)) + 1 / s3) / (B * s1))**2
    A2 = ((4 * a + 3) / B)**2
    Vmax = max(A1, A2)
    large = Vmax * (1 / nu - 1)
    E0 = small + large
    marg = g * (1 - E0) - 1
    if verbose:
        print("M0", M0, "M0>=3J0^3+Z0^3", M0 >= 3 * J0**3 + Z0**3)
        print("alpha", float(alpha), "nu", float(nu), "g", float(g))
        print("small", float(small), "large", float(large), "E0", float(E0))
        print("g(1-E0)-1", float(marg))
    return marg

M0 = 654387561
check(M0)
# also: where does the margin cross zero? (bisect, coarse)
lo, hi = 6 * 10**8, M0
while hi - lo > 1000:
    mid = (lo + hi) // 2
    if check(mid, verbose=False) > 0: hi = mid
    else: lo = mid
print("margin crosses 0 between", lo, hi)
# exact parameter checks at M0 itself using actual floor formulas
for M in [M0, M0 + 1, 654400000]:
    U = -(-39 * M // 100)
    a = (3 * U - M - 30) // 36
    N = (U - 3) // 2
    print(M, "U", U, "a", a, "N", N, "a/M>=alpha", Fr(a, M) >= (Fr(17, 100) - Fr(65, M0)) / 36,
          "N/M>=nu", Fr(N, M) >= Fr(39, 200) - Fr(2, M0), "B", 9 * a * a + 5 * a + 1)
