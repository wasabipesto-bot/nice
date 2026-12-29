#!/usr/bin/env python3
# outside the hypotheses, at sizes where the bounds are below one (R = 1, n = 1)
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from own import legal_case, grouped, tests, Dof, bounds
rng = random.Random(7)
for (p, j0) in ((1009, 3), (2003, 300)):
    cs = legal_case(p, 1, 1, j0, rng)
    b = p; S = [d for d in range(1, b) if cs.inS(d)]
    bins, words = tests(cs)
    for uname, u in (('lam', 1 - Fr(2 * j0, b)), ('mean', Fr(len(S), p))):
        D = Dof(u, bins, words, 1)
        z = S[len(S) // 2]; other = S[len(S) // 3]
        for label, zz, F in (('z in S and F', z, {z}), ('z not in F, F={other}', z, {other}),
                             ('z not in F, F empty', z, set()), ('z frozen (not in S)', min(cs.frozen), {min(cs.frozen)}),
                             ('|F|=2>n', z, {z, other})):
            for slot in (0, 1):
                P = grouped(cs, slot, zz, F, 'draw')
                B = bounds(p, 1, 1, u, D, len(F))
                lhs = abs(b * u * P - 1)
                print(f"p={p} j0={j0} u={uname}:{float(u):.4f} D={float(D):.2e} {label:24s} slot={slot} "
                      f"|buP-1|={float(lhs):.4e} precise={float(B['precise']):.4e} uniform={float(B['uniform']):.4e} "
                      f"{'VIOLATES precise' if lhs > B['precise'] else ''}")
