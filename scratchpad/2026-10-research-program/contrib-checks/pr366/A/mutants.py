"""Referee A, pull request 366: full rows at the smallest B allowed by `minorant` (16/B = 1/100, b = B = 1600),
the reference point at the far end of the parent; the correct test and two changed tests. Imports curves.py."""
import sys
sys.path.insert(0, sys.argv[1])
from curves import Curve, test, left, right, p, Q
from math import floor

b = B = 1600; m = b * B; eps = Q(16, B)
assert eps == Q(1, 100)
res = {}
for q in ('3/2', '2/3'):
    chosen = []
    for i in range(14000, 19601):
        a = Q(i, 20000)
        z = (Q(2, 3) * a)**2 if q == '3/2' else (Q(2, 3) / a)**3
        fB = B * z - floor(B * z)
        if (q == '3/2' and fB > Q(97, 100)) or (q == '2/3' and fB < Q(3, 100)):
            P = floor(B * z)
            if Q(B, 8) <= P and P + 1 <= B and all(P != c[1] for c in chosen):
                chosen.append((a, P))
        if len(chosen) >= 20: break
    ok_bad = 0; units = 0; acc = 0; mut0 = []; mutrev = 0; inb = 0; rejlong = 0
    for a, P in chosen:
        for r in range(b):
            s = Curve(q, m, b * P + r)
            if not s.inband(): inb += 1; continue
            units += 1
            j = s.floorY0()
            st = s.long_status(j)[0]
            t = test(s, j, a, eps)
            if t:
                acc += 1
                if st != 'yes': ok_bad += 1
            elif st == 'yes': rejlong += 1
            if test(s, j, a, Q(0)) and st == 'no': mut0.append((str(a), P, r))
            if test(s, j, a, -eps) and st == 'no': mutrev += 1     # margin of the other sign: accept(+2 eps)
    print(f"q={q}: parents {len(chosen)} (a from {chosen[0][0]} to {chosen[-1][0]}), units {units} (skipped, InBand fails: {inb})")
    print(f"  correct test (margin 2eps, eps=1/100): accepted {acc}, accepted but Long not certified {ok_bad}, rejected yet Long {rejlong}")
    print(f"  MUTANT margin 0: accepted and certified NON-Long: {len(mut0)}; instances {mut0[:3]}")
    print(f"  MUTANT margin reversed (accept(+2eps)): accepted and certified NON-Long: {mutrev}")
