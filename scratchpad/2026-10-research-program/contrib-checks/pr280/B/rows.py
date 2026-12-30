"""Referee B, PR 280: single rows (fixed v) at large K, exact integers, against the per-v bounds.

K = m^3 (R = m integer) so every comparison is exact.  For each v = b > 0 (u = -a < 0):
  count_v = #{a : vertex and shell conditions, ||beta a^2/(3b)|| <= 2 min(beta, 1/m)}
compared with 105 pi^2 m^2 (per_vertex), 9(8 beta K + 1) and 81 m^2 (spacing, beta <= 1/m), and in the
Fourier range (m >= 20, beta >= 1/m) with cost(4K+1, H, 4K, L) = pi^2/4 (n/H + 8 M sqrt(HL) + 36/sqrt(HL)),
H = floor(m/10), L = 2 beta/(3b): the instance of vertex_count of PR 278 that VSFourier uses.
Size limit: K <= KMAX, iterations <= ITER_LIMIT.
"""
import sys
from fractions import Fraction as F
from math import isqrt, log

KMAX = 30_000_000
ITER_LIMIT = 600_000_000
PI2_LO = F(98696044, 10**7)
PI2_HI = F(98696045, 10**7)
_it = 0


def sqrt_lo(x, S=10**12):
    x = F(x)
    return F(isqrt(x.numerator * x.denominator * S * S), x.denominator * S)


def sqrt_hi(x, S=10**12):
    x = F(x)
    return F(isqrt(x.numerator * x.denominator * S * S) + 1, x.denominator * S)


def row(m, p, q, b):
    global _it
    K = m**3
    assert K <= KMAX
    small = p * m <= q                     # beta <= 1/m
    lo = max((3 * b + 3) // 4, K if b < K else 1)
    hi = min(3 * b, 2 * K - 1)
    _it += max(0, hi - lo + 1)
    assert _it <= ITER_LIMIT
    den = 3 * q * b
    c = 0
    for a in range(lo, hi + 1):
        r = (p * a * a) % den
        d = r if 2 * r <= den else den - r
        if small:
            if d * q <= 2 * p * den:
                c += 1
        else:
            if d * m <= 2 * den:          # d/den <= 2/m
                c += 1
    return c, small, hi - lo + 1


def cost_lo(m, beta, b):
    """Lower enclosure of cost(4K+1, H, 4K, 2 beta/(3b)) (so 'count <= cost_lo' implies count <= cost)."""
    K = m**3
    H = m // 10
    L = 2 * beta / (3 * b)
    HL = H * L
    inner = F(4 * K + 1, H) + 8 * 4 * K * sqrt_lo(HL) + 36 / sqrt_hi(HL)
    return PI2_LO / 4 * inner


if __name__ == "__main__":
    m = int(sys.argv[1])
    K = m**3
    for s in sys.argv[2:]:
        beta = F(s)
        p, q = beta.numerator, beta.denominator
        for b in sorted({(K + 2) // 3, (K + 1) // 2, (2 * K + 2) // 3, K, (3 * K) // 2, 2 * K - 1}):
            c, small, n_u = row(m, p, q, b)
            out = "m=R=%d K=%d beta=%s reg=%s v=%d #u_in_cone=%d count_v=%d count_v/R^2=%.4f" % (
                m, K, beta, "spacing" if small else "fourier", b, n_u, c, c / m**2)
            out += " per_vertex(105pi2R2):%s" % (c <= 105 * PI2_LO * m * m)
            if small:
                out += " 9(8bK+1):%s 81R2:%s" % (c <= 9 * (8 * beta * K + 1), c <= 81 * m * m)
            elif m >= 20:
                cl = cost_lo(m, beta, b)
                out += " cost278=%.1f count<=cost:%s cost/(105pi2R2)=%.4f" % (
                    float(cl), c <= cl, float(cl / (105 * PI2_HI * m * m)))
            # mutant: per-v bound with exponent e < 2; smallest e that the row still satisfies
            if c > 0:
                e_star = log(c / (105 * float(PI2_HI))) / log(m) if m > 1 else float("nan")
                out += " exponent_needed=%.4f" % e_star
            print(out, flush=True)
    print("iterations", _it)
