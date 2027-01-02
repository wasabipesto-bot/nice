"""Referee B, pull request 376: the counts the notes report for check.py (1,800 row tests, 1,075 with overlap,
99 radix controls; 55 parents / 2,447 children for fast t^2, 224 / 12,586 for fast t^3), recomputed from the
notes' description with own code. Exact integers and fractions."""
from fractions import Fraction as Fr
from math import isqrt

def icbrt(n):
    r = int(round(n ** (1.0 / 3)))
    while r ** 3 > n: r -= 1
    while (r + 1) ** 3 <= n: r += 1
    return r

# Row tests: B = 10..59, anti-diagonal family (P, B-1-(P-o)), six offset sets on each side.
total = over = 0
for B in range(10, 60):
    o = -((-B) // 8); n = B - o
    fam = [(o + t, B - 1 - t) for t in range(n)]
    choices = [frozenset(), frozenset([0]), frozenset([n - 1]), frozenset([0, n - 1]),
               frozenset(range(0, n, 2)), frozenset(range(n))]
    for E in choices:
        for F in choices:
            lost = len([1 for (P, Q) in fam if (P - o) in E or (Q - o) in F])
            assert lost <= len(E) + len(F)
            total += 1
            if lost < len(E) + len(F): over += 1
print(f"row tests {total}, with overlap {over} (notes: 1,800 and 1,075)")
print(f"radix controls: b = 2..100 gives {len(range(2, 101))} radices (notes: 99)")

# Curved tests. Fast t^f, slow t^(5-f); scale m; slow label of a fast position x (rational) at scale m:
# floor(m*(x/m)^((5-f)/f)). A span [x, x+19/25] is kept if it stays in one slow unit.
def slow_floor(m, x, f):
    # f=2: floor(m (x/m)^{3/2}) = floor(sqrt(x^3/m)); f=3: floor(m (x/m)^{2/3}) = floor(cbrt(m x^2))
    if f == 2:
        v = Fr(x) ** 3 / m
        return isqrt(v.numerator // v.denominator)
    v = m * Fr(x) ** 2
    return icbrt(v.numerator // v.denominator)

def slow_le(m, x, f, N):   # slow height at x <= N
    return (Fr(x) ** 3 <= Fr(N) ** 2 * m) if f == 2 else (m * Fr(x) ** 2 <= Fr(N) ** 3)

def keep(m, x, f):
    s = slow_floor(m, x, f)
    return s if slow_le(m, x + Fr(19, 25), f, s + 1) else None

for f in (2, 3):
    lo_t, hi_t = (Fr(1, 2), Fr(2, 3) - Fr(1, 1000)) if f == 2 else (Fr(2, 3) + Fr(1, 1000), Fr(199, 200))
    parents = kids = kids0 = 0
    for b in (53, 64, 101, 132, 237, 253):
        lo_P = -((-b * lo_t ** f).numerator // (b * lo_t ** f).denominator)
        hi_P = (b * hi_t ** f).numerator // (b * hi_t ** f).denominator
        slows = set(); fk = set(); sk = set()
        for P in range(lo_P, hi_P):
            Q = keep(b, P, f)
            if Q is None or 8 * Q < b or Q == P: continue
            assert Q not in slows; slows.add(Q); parents += 1
            prev = -1
            for i in range(b * 19 // 25):
                h = keep(b * b, b * P + i, f)
                if h is None: continue
                s = h - b * Q
                assert prev < s < b; prev = s
                if len({P, Q, i, s}) == 4:
                    kids += 1; fk.add(b * P + i); sk.add(h)
        assert len(fk) == len(sk) == kids - kids0, "label collision among the children"
        kids0 = kids
    print(f"fast t^{f}: {parents} parents, {kids} children (notes: " + ("55 and 2,447)" if f == 2 else "224 and 12,586)"))
