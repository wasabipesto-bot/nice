"""Referee B, PR 368: the counts the notes report for check.py, rebuilt from the notes' description.

Notes: b = B = 216, m = b*b; fast unit k (integer), slow height Y(x) = m (x/m)^q, floor l = floor Y(k).
Sample: 'first' if Y(k + 19/25) <= l+1 (portion [k, k+19/25] in slow unit l);
        'later' if Y(k + 6/25) >= l+1 and Y(k+1) <= l+2 (portion [k+6/25, k+1] in slow unit l+1).
Rows (P, Q) = (k div b, l div b), kept only if 8 min(P, Q) >= b and Y(k+1) <= b(Q+1).
Integral slow starts: Y(k) an integer. Masks per row: {}, {0}, [0, b/4), multiples of 4, [0, b).
Rejected: sampled r not in D with slow label t in D. Clipped control: slow unit bQ+t not wholly inside
[Y(k0), Y(k1+1)] with k0, k1 the first and last sampled unit of the row.
Own method: all comparisons Y(x) <= L for rational x = n/d decided exactly by integer powers of both sides
(x^3 <= L^2 m for q = 3/2;  x^2 m <= L^3 for q = 2/3), floors by integer roots. Standard library only.
"""
from fractions import Fraction as Fr
from math import isqrt, ceil, floor
import sys


def icbrt(n):
    x = int(round(n ** (1 / 3))) if n < 2 ** 1000 else 1 << (n.bit_length() // 3 + 1)
    while x ** 3 > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x


def le(q, m, x, L):
    """Y(x) <= L exactly, x a Fraction >= 0, L integer >= 0."""
    if q == Fr(3, 2):
        return x ** 3 <= Fr(L) ** 2 * m
    return x ** 2 * m <= Fr(L) ** 3


def fl(q, m, k):
    """floor Y(k) for integer k."""
    if q == Fr(3, 2):
        return isqrt(k ** 3 // m)
    return icbrt(k * k * m)


def run(b, q, lo, hi):
    m = b * b
    # fast range: k from ceil(m*lo_fast) to floor(m*hi_fast) exclusive, lo/hi given in t; fast = t^2 or t^3
    f = 2 if q == Fr(3, 2) else 3
    k0 = ceil(m * lo ** f)
    k1 = floor(m * hi ** f)
    rows = {}
    first = later = ties = 0
    for k in range(k0, k1):
        l = fl(q, m, k)
        assert not lt(q, m, Fr(k), l) and lt(q, m, Fr(k), l + 1)
        P, r = divmod(k, b)
        Q = l // b
        if 8 * min(P, Q) < b or not le(q, m, Fr(k + 1), b * (Q + 1)):
            continue
        # integral slow start: Y(k) == l exactly  <=>  Y(k) <= l (Y(k) >= l by floor)
        if le(q, m, Fr(k), l):
            ties += 1
        if le(q, m, k + Fr(19, 25), l + 1):
            first += 1
            L = l
        elif not lt(q, m, k + Fr(6, 25), l + 1):
            # Y(k+6/25) >= l+1: the slow unit l+1 is entered by k+6/25
            assert le(q, m, Fr(k + 1), l + 2)
            later += 1
            L = l + 1
        else:
            continue
        t = L - b * Q
        assert 0 <= t < b
        rows.setdefault((P, Q), []).append((r, t))
    checks = rejected = clipped = 0
    dup = 0
    for (P, Q), pairs in rows.items():
        for (r1, t1), (r2, t2) in zip(pairs, pairs[1:]):
            assert r1 < r2 and t1 < t2
        masks = [set(), {0}, set(range(b // 4)), set(range(0, b, 4)), set(range(b))]
        for D in masks:
            lost = [(r, t) for r, t in pairs if r not in D and t in D]
            dup += len(lost) - len({t for _, t in lost})
            checks += 1
            rejected += len(lost)
            ka, kb = b * P + pairs[0][0], b * P + pairs[-1][0]
            for r, t in lost:
                s = b * Q + t
                # wholly inside [Y(ka), Y(kb+1)]:  Y(ka) <= s  and  s+1 <= Y(kb+1)
                inside = le(q, m, Fr(ka), s) and not lt(q, m, Fr(kb + 1), s + 1)
                clipped += (not inside)
    return dict(first=first, later=later, ties=ties, rows=len(rows), checks=checks,
                rejected=rejected, clipped=clipped, dup=dup)


def lt(q, m, x, L):
    """Y(x) < L exactly."""
    if q == Fr(3, 2):
        return x ** 3 < Fr(L) ** 2 * m
    return x ** 2 * m < Fr(L) ** 3


if __name__ == "__main__":
    b = 216
    a = run(b, Fr(3, 2), Fr(1, 2), Fr(2, 3))
    c = run(b, Fr(2, 3), Fr(2, 3), Fr(199, 200))
    print("square-fast (q=3/2):", a)
    print("cube-fast   (q=2/3):", c)
    print("witnesses", a["first"] + a["later"], c["first"] + c["later"],
          "ties", a["ties"] + c["ties"], "checks", a["checks"] + c["checks"],
          "rejected", a["rejected"] + c["rejected"], "clipped", a["clipped"], c["clipped"],
          "dup", a["dup"] + c["dup"])
