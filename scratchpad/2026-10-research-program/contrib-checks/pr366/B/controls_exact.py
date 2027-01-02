"""Referee B, pull request 366: the branch counts of the contributed check.py's `curved` control, recomputed in exact
integer/rational arithmetic (own code, independent of controls.py's 60-digit evaluation). The slow height at the
left end of fast unit k is h = m (k/m)^(s/p); h^p = k^s m^(p-s) is rational; floor(h) = j is the integer p-th root
of h^p; fract(h) <= L iff h^p <= (j+L)^p, fract(h) >= R iff h^p >= (j+R)^p."""
from fractions import Fraction as Q
from math import floor
b = B = 10000; m = b * B; eps = Q(16, B)
def depth(a): return Q(31, 100) + Q(3, 10) / a
def iroot(y, p):                     # floor of y^(1/p), y a positive Fraction
    lo, hi = 0, 1
    while hi**p <= y: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**p <= y: lo = mid
        else: hi = mid
    return lo
out = []
F1 = F2 = G = 0
per_ref = []
for p, s, refs in ((2, 3, (51, 55, 60, 65)), (3, 2, (70, 75, 80, 90, 99))):
    for i in refs:
        t0 = Q(i, 100); a = Q(s, p) * t0**(s - p); P = floor(B * t0**p)
        L = 1 - a * depth(a) - 2 * eps; R = 1 - a * (1 - depth(a)) + 2 * eps
        f1 = f2 = g = 0
        for r in range(0, b, 17):
            k = b * P + r
            y = Q(k**s) * Q(m)**(p - s)
            j = iroot(y, p)
            if y <= (j + L)**p: f1 += 1
            elif y >= (j + R)**p: f2 += 1
            else: g += 1
        per_ref.append((p, i, P, f1, f2, g)); F1 += f1; F2 += f2; G += g
for row in per_ref: out.append("fast t^%d t0=%d/100 P=%d: first %d second %d gap %d" % row)
out.append("exact totals over %d offsets: first %d, second %d, gap %d" % (F1 + F2 + G, F1, F2, G))
open("controls_exact.out", "w").write("\n".join(out) + "\n")
print("\n".join(out))
