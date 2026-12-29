# Referee A, PR 254: the contributed check's totals from the formulas (own code): (role, schedule) pairs
# perm(b,d)*comb(b-d,l)*comb(m,a) and matches = total * a!(l)_(m-a)/(b)_m, over b in {10, 20}, d <= b/10, a <= d.
from math import comb, perm, factorial
from fractions import Fraction as F
T = H = 0
for b in (10, 20):
    z, m = 3*b//4, b//5
    for d in range(1 + b//10):
        for a in range(d + 1):
            l = b - z - d
            tot = perm(b, d) * comb(b - d, l) * comb(m, a)
            pi = F(factorial(a) * (perm(l, m - a) if m - a <= l else 0), perm(b, m))
            h = tot * pi
            assert h.denominator == 1
            T += tot; H += int(h)
            print((b, d, a), "l", l, "k", l - m + a, "pairs", tot, "matches", int(h), "pi", pi)
print("total pairs", T, "total matches", H)
