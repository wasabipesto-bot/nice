# lytest.py (brief C4M): tests of Lemma LY (three prefixes), Corollary LY0 (e = 0 count), Lemma AF (collinearity)
# from the pinned definitions, exhaustive over every triple of valid prefixes sharing a window at some suffix.
# Usage: python3 lytest.py b s e
# Definitions: B = b^s, U = b^(s+e), N = B*U = b^L; valid x in [U/b, U), y in [0, B), n = xB + y;
#   Z(x, y) = n^3 mod B*N (the cube mod b^(L+s)); window = Z // N; lift H_y(x) = (Z - y^3)/B (an integer, = T mod N,
#   lying in [(kN - y^3)/B, ((k+1)N - y^3)/B) for window k: an interval of length U).
# For x1 < x2 < x3 with equal windows at y: h = gcd(x2-x1, x3-x2), al = (x2-x1)/h, be = (x3-x2)/h, P = al + be,
#   Q = h^2 al be (al+be), S = x1+x2+x3, weights c = (be, -P, al); z = sum c_i H_y(x_i).
#   LY claim: z = B z', z' == B Q S + 3 Q y (mod U), |z'| < P b^e.   Mutants: |z'| < (P-1) b^e; z' == BQS + Qy (no 3).
#   LY0 claim (e = 0): #{y : equal windows at y} <= g (2 floor((P-1)/g) + 1), g = gcd(3Q, B).
#        Mutants: g replaced by gcd(Q, B); P replaced by P - 1.
#   AF claim (e = 0): if g >= P then z = 0 at every such y.   Mutant: AF with g >= P - 1 in place of g >= P.
import sys
from math import gcd
from collections import defaultdict
b, s, e = map(int, sys.argv[1:4])
B = b ** s; U = b ** (s + e); N = B * U; M = B * N
xs = list(range(U // b, U))
cnt = defaultdict(int)
fails = dict(LY=0, LYmut=0, LYmut3=0, LY0=0, LY0mut3=0, LY0mutP=0, AF=0, AFmut=0)
maxratio = 0.0; checked = 0; tight = 0; maxratio0 = 0.0
for y in range(B):
    y3 = y ** 3
    groups = defaultdict(list)
    for x in xs:
        Zv = (x * B + y) ** 3 % M
        groups[Zv // N].append((x, (Zv - y3) // B))
    for g_ in groups.values():
        m = len(g_)
        if m < 3: continue
        for i in range(m):
            x1, H1 = g_[i]
            for j in range(i + 1, m):
                x2, H2 = g_[j]
                for k in range(j + 1, m):
                    x3, H3 = g_[k]
                    d1, d2 = x2 - x1, x3 - x2
                    h = gcd(d1, d2); al, be = d1 // h, d2 // h; P = al + be
                    Q = h * h * al * be * P; S = x1 + x2 + x3
                    z = be * H1 - P * H2 + al * H3
                    checked += 1
                    ok = (z % B == 0)
                    if ok:
                        zp = z // B
                        ok = ((zp - (B * Q * S + 3 * Q * y)) % U == 0) and abs(zp) < P * b ** e
                        if abs(zp) >= (P - 1) * b ** e: fails['LYmut'] += 1
                        if (zp - (B * Q * S + Q * y)) % U != 0: fails['LYmut3'] += 1
                        r = abs(zp) / (P * b ** e)
                        if r > maxratio: maxratio = r
                    if not ok: fails['LY'] += 1
                    cnt[(x1, x2, x3)] += 1
                    if e == 0:
                        g = gcd(3 * Q, B)
                        if g >= P and z != 0: fails['AF'] += 1
                        if g >= P - 1 and z != 0: fails['AFmut'] += 1
if e == 0:
    for (x1, x2, x3), c in cnt.items():
        d1, d2 = x2 - x1, x3 - x2
        h = gcd(d1, d2); al, be = d1 // h, d2 // h; P = al + be; Q = h * h * al * be * P
        g = gcd(3 * Q, B); bound = g * (2 * ((P - 1) // g) + 1)
        if c > bound: fails['LY0'] += 1
        if c == bound: tight += 1
        if c / bound > maxratio0: maxratio0 = c / bound
        g2 = gcd(Q, B)
        if c > g2 * (2 * ((P - 1) // g2) + 1): fails['LY0mut3'] += 1
        if P >= 2 and c > g * (2 * ((P - 2) // g) + 1): fails['LY0mutP'] += 1
print(f"b={b} s={s} e={e}: triple-columns checked {checked}, triples {len(cnt)}; failures {fails}; "
      f"max |z'|/(P b^e) {maxratio:.4f}" + (f"; LY0 max count/bound {maxratio0:.4f}, attained {tight}" if e == 0 else ""))
