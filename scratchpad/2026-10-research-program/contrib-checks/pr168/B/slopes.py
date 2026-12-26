# PR 168 referee B: "one slope carries at most one line with a consecutive flat triple" (section 2) on exact
# rational quadratics f(z) = (z - c)^2 / K + beta*z, tolerance eps = 1/E, z in [z0, z0 + L).
# Hypotheses of the lemma: eps*R <= 1/24 with R^2 = 2 eps / a, a = 1/K, and L*eps <= 1.  Tested: inside the
# hypotheses, no slope with two lines; flat <= 2R + (48/5) L eps; nonflat <= 2^(2/3) L a^(1/3) + 8 L eps.
# Mutant: L = 4E (length beyond 1/eps): expect two lines of one slope somewhere.
from fractions import Fraction as F
from math import gcd, isqrt
import sys
def run(K, E, L, c, beta, z0):
    a = F(1, K); eps = F(1, E)
    pts = []
    for z in range(z0, z0 + L):
        f = F((z - c) ** 2, K) + beta * z
        k = (f.numerator * 2 + f.denominator) // (2 * f.denominator)
        if abs(f - k) < eps: pts.append((z, k))
    lines = {}; nf = fl = 0; two = 0
    for (x1, k1), (x2, k2), (x3, k3) in zip(pts, pts[1:], pts[2:]):
        h, g = x2 - x1, x3 - x2
        if g * k1 - (h + g) * k2 + h * k3 != 0: nf += 1; continue
        fl += 1
        du, dz = k3 - k1, x3 - x1; gg = gcd(abs(du), dz); u, q = du // gg, dz // gg
        cpt = q * k1 - u * x1
        lines.setdefault((u, q), set()).add(cpt)
    two = sum(1 for v in lines.values() if len(v) > 1)
    R2 = 2 * eps * K
    return two, nf, fl, R2, len(pts)
inside = dict(cases=0, two=0, flatviol=0, nonflatviol=0, flats=0)
mut = dict(cases=0, two=0)
for K in range(50, 2000, 37):
    for E in (50, 97, 200, 401, 1000):
        eps = 1 / E; R2 = 2 * K / E
        if eps * eps * R2 > 1 / 576: continue
        for c, beta, z0 in ((0, F(0), 0), (7, F(1, 3), -E // 2), (K // 2, F(2, 7), 0), (0, F(0), -E // 2)):
            two, nf, fl, R2f, n = run(K, E, E, c, beta, z0)
            inside['cases'] += 1; inside['two'] += two; inside['flats'] += fl
            R = float(R2f) ** 0.5; L = E
            if fl > 2 * R + 9.6 * L / E + 1e-9: inside['flatviol'] += 1
            if nf > 2 ** (2 / 3) * L * (1 / K) ** (1 / 3) + 8 * L / E + 1e-9: inside['nonflatviol'] += 1
            two_m, *_ = run(K, E, 4 * E, c, beta, z0 - E)
            mut['cases'] += 1; mut['two'] += (two_m > 0)
print("inside hypotheses:", inside)
print("mutant L = 4/eps:", mut)
