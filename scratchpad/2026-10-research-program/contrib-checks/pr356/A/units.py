"""Referee A, PR 356: the curved units themselves, q = 3/2 and q = 2/3 (own code).

For every unit [x, x+1) of the slope window at a given b, decide by the record's definition whether some
intersection of the graph G(x) = b (x/b)^q with a slow cell has fast length >= d(a(left end)), with 60-digit
decimals (perfect powers detected and made exact), and check
    accept(-32/b) <= hit <= accept(32/b)   (unit_bound),
count N and sum p(a(x)), and record the smallest distance of any decision to its threshold.
Usage: python3 units.py b q x_from x_to [frac_num frac_den]
"""
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as Q
from math import isqrt

getcontext().prec = 60
TH = D(3) / D(2)
TW = D(2) / D(3)


def icbrt(n):
    r = int(round(n ** (1.0 / 3))) if n < 2 ** 1000 else None
    for c in (r - 1, r, r + 1):
        if c >= 0 and c ** 3 == n:
            return c
    return None


def exact_root(num, den, k):
    """k-th root of num/den if rational, else None (num, den positive ints)."""
    if k == 2:
        a, c = isqrt(num), isqrt(den)
        return Q(a, c) if a * a == num and c * c == den else None
    a, c = icbrt(num), icbrt(den)
    return Q(a, c) if a is not None and c is not None else None


def todec(f):
    return D(f.numerator) / D(f.denominator)


def G(q, b, x):
    """b (x/b)^q for rational x > 0, as Decimal (exact if rational)."""
    x = Q(x)
    if q == "3/2":   # sqrt(x^3/b)
        v = x ** 3 / b
        e = exact_root(v.numerator, v.denominator, 2)
        return todec(e) if e is not None else (todec(v)).sqrt()
    v = x * x * b    # cbrt(b x^2)
    e = exact_root(v.numerator, v.denominator, 3)
    return todec(e) if e is not None else todec(v) ** (D(1) / D(3))


def Ginv(q, b, y):
    """the x with G(x) = y, for integer y >= 1: b (y/b)^(1/q)."""
    y = Q(y)
    if q == "3/2":   # cbrt(b y^2)
        v = b * y * y
        e = exact_root(v.numerator, v.denominator, 3)
        return todec(e) if e is not None else todec(v) ** (D(1) / D(3))
    v = y ** 3 / b   # sqrt(y^3/b)
    e = exact_root(v.numerator, v.denominator, 2)
    return todec(e) if e is not None else todec(v).sqrt()


def slope(q, b, x):
    xb = x / D(b)
    return TH * xb.sqrt() if q == "3/2" else TW / (xb ** (D(1) / D(3)))


def dep(a):
    return D(31) / 100 + D(3) / (10 * a)


def main():
    b, q, x0, x1 = int(sys.argv[1]), sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
    fr = Q(int(sys.argv[5]), int(sys.argv[6])) if len(sys.argv) > 6 else Q(0)
    z = D(32) / D(b)
    N = 0
    S = D(0)
    changed = 0
    npieces_max = 0
    closest = D(1)
    worst_ratio = D(0)
    units = 0
    for xi in range(x0, x1):
        xr = Q(xi) + fr
        x = todec(xr)
        a0 = slope(q, b, x)
        a1 = slope(q, b, x + 1)
        assert D(2) / 3 <= min(a0, a1) and max(a0, a1) <= 1, ("slope window", xi)
        Y0 = G(q, b, xr)
        m = int(Y0)          # floor (Y0 > 0)
        u = Y0 - m
        # intersections: left ends r0 = 0, r_k = Ginv(m+k) - x while < 1
        ends = [D(0)]
        k = 1
        while True:
            c = Ginv(q, b, m + k) - x
            if c >= 1:
                ends.append(D(1))
                break
            ends.append(c)
            k += 1
        npieces_max = max(npieces_max, len(ends) - 1)
        hit = False
        for r, s in zip(ends, ends[1:]):
            if s <= r:
                continue
            dd = dep(slope(q, b, x + r))
            margin = (s - r) - dd
            closest = min(closest, abs(margin))
            if margin >= 0:
                hit = True
        le = D(1) - a0 * dep(a0)
        ri = D(1) - a0 * (1 - dep(a0))
        closest = min(closest, abs(u - le - z), abs(u - le + z), abs(u - ri + z), abs(u - ri - z))
        acc = lambda zz: (u <= le + zz) or (u >= ri - zz)
        assert acc(-z) <= hit <= acc(z), ("unit_bound fails", xi)
        changed += hit != acc(D(0))
        # how far inside the 32/b margin the true boundary sits (diagnostic)
        N += hit
        S += D(2) / 5 + D(19) / 50 * a0
        units += 1
    print(f"b={b} q={q} units x in [{x0},{x1}) + {fr}: n={units} N={N} sum_p={S:.6f} "
          f"N-sum_p={D(N)-S:.6f} changed_vs_zero_margin={changed} max_pieces={npieces_max} "
          f"closest_decision={closest:.3e} 50b+64={50*b+64}")


if __name__ == "__main__":
    main()
