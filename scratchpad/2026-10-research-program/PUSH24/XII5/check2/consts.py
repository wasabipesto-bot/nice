# Independent recomputation of B1(alpha), R, u, H, delta from PROOF.md section 0 definitions,
# using exact rationals for the B1 condition and mpmath-free high precision (decimal) elsewhere.
from fractions import Fraction as Fr
import math, sys

def cond(alpha, m):
    # sqrt(m)(4b - t) < t^2 (1 - 16/b^3), t = (alpha m - 6)/2  -- exact: compare squares (both sides positive?)
    b = m + 1
    t = (alpha * m - 6) / 2
    lhs_fac = 4 * b - t          # positive
    rhs = t * t * (1 - Fr(16, b ** 3))
    if t <= 0 or rhs <= 0:
        return False
    # sqrt(m) * lhs_fac < rhs  <=> m * lhs_fac^2 < rhs^2
    return m * lhs_fac * lhs_fac < rhs * rhs

def B1(alpha):
    lo, hi = 10, 10 ** 12
    assert cond(alpha, hi) and not cond(alpha, lo)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if cond(alpha, mid):
            hi = mid
        else:
            lo = mid
    return hi

def delta(alpha, m):
    b = m + 1
    t = (alpha * m - 6) / 2
    return (Fr(1, 2) - Fr(8, b ** 3)) / (2 * b / t - Fr(1, 2))

def BT(T, r):
    return (1 + Fr(r * r) / (4 * T * T)) / math.sqrt(r)

for alpha in [Fr(1, 8), Fr(1, 10), Fr(3, 40), Fr(1, 14), Fr(1, 20), Fr(1, 30)]:
    m = B1(alpha)
    # grid check above B1 that condition holds (monotonicity numerically)
    bad = [mm for mm in list(range(m, m + 2000)) + [m * k for k in (2, 3, 5, 10, 100, 1000)] if not cond(alpha, mm)]
    t = (alpha * m - 6) / 2
    d = delta(alpha, m)
    df = float(d)
    R = 1
    while float(BT(t, R)) >= df:
        R += 1
    u = R ** 0.75 / (float(t) * math.sqrt(df))
    H = (m / float(t)) / (math.pi * math.sqrt(df) * math.sqrt(1 - u * u))
    approx = float((2 / alpha) * (8 / alpha - 1)) ** 2
    print(f"alpha={alpha} B1={m} cond(B1-1)={cond(alpha, m-1)} bad_above={bad[:3]} R={R} "
          f"BT(R-1)={float(BT(t,R-1)):.6f} delta={df:.6f} u={u:.4f} H={H:.3f} approx={approx:.0f} "
          f"g<= {m/float(alpha*m-7):.3f}")
