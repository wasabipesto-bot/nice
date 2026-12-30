#!/usr/bin/env python3
"""PR 278, referee B: the contributed controls' numbers, recomputed with own code (exact rationals;
the one bound in Decimal at 70 digits). The family list is rebuilt from what the contributed
check.py says it tests (read, not run)."""
from fractions import Fraction as Q
from decimal import Decimal as D, getcontext
getcontext().prec = 70
MAXN = 20000

def dist(x):
    f = x - (x.numerator // x.denominator); return min(f, 1 - f)

def pi70():
    def at(x):
        x = D(x); x2 = x * x; p = 1 / x; s = p; k = 1; sg = -1
        while True:
            p /= x2; t = p / (2 * k + 1)
            if t < D(10) ** -75: return s
            s += sg * t; sg = -sg; k += 1
    return 16 * at(5) - 4 * at(239)
PI = pi70()

def cost(n, H, M, L):
    r = (D(H) * D(L.numerator) / D(L.denominator)).sqrt()
    return PI * PI / 4 * (D(n) / H + 8 * D(M) * r + 36 / r)

fam = 0; samples = 0; ints = 0; ends = 0; quads = 0; notes = []
def family(xs, H, rho):
    global fam, samples, ints, ends
    assert len(xs) <= MAXN
    fam += 1; samples += len(xs)
    ints += sum(1 for x in xs if dist(x) == 0)
    ends += sum(1 for x in xs if dist(x) == Q(1, 2 * H))
    return sum(1 for x in xs if dist(x) <= rho)

for H in (1, 2, 3, 4, 7, 10, 16, 31, 64, 101):
    r = Q(1, 2 * H); eps = r / 1000
    family([], H, r)
    for z in (-13, 0, 7):
        xs = [z + s * t for s in (-1, 1) for t in (0, r - eps, r, r + eps)] + [z + r, z + r]
        h1 = family(xs, H, r); h2 = family(xs, H, r - eps)
        notes.append((H, z, h1, h2))
    family([Q(i, 3 * H) - 2 for i in range(3 * H)], H, r)
    for v in (-5, 5):
        xs = [Q(15) * u * u / (3 * v) for u in range(-21, 22)]
        h = family(xs, H, r); quads += 1
        assert h == 43
        xs = [Q(2, 7) * u * u / (3 * v) for u in range(-53, 54)]
        family(xs, H, r / 2); quads += 1
J = 8192
xs = [Q(3, 32) * u * u / (3 * 4096) for u in range(-J, J + 1)]
hits = family(xs, 16, Q(1, 32)); quads += 1
c = cost(2 * J + 1, 16, 2 * J, 2 * Q(3, 32) / (3 * 4096))
print("families", fam, "samples", samples, "integers", ints, "endpoint samples", ends, "quadratic families", quads)
print("hits at H, radius r and r-eps per translate:",
      sorted(set((H == 1, h1, h2) for H, z, h1, h2 in notes)))
print("last family: n =", 2 * J + 1, "hits =", hits, "B =", f"{c:.6f}")
