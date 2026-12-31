"""Referee B, PR 298: recount the case list that NOTES.md 'Controls' describes (D in 1,2,3,5,8,16,23,32;
q in D, D+1, 2D+1; five offsets; five shifts; rho in 1/(2D), 1/D, 1/3, 1/2, 2/3 and the largest and smallest
node distance, zero removed). Exact Fractions only: the counts need no kernel value. Written from the
description in NOTES.md; the contributed script is not run."""
from fractions import Fraction as Q


def dist(t):
    f = t - (t.numerator // t.denominator)
    return min(f, 1 - f)


cases = tight = trans = tails = ties = nontriv = alias = 0
for D in (1, 2, 3, 5, 8, 16, 23, 32):
    alias += D > 1
    for q in (D, D + 1, 2 * D + 1):
        for x in (Q(0), Q(1, q), Q(-1, 2 * q), Q(1, 7), 1 - Q(1, 3 * q)):
            cases += 1
            tight += q == D
            trans += 5
            ds = [dist(x - Q(j, q)) for j in range(q)]
            rs = {Q(1, 2 * D), Q(1, D), Q(1, 3), Q(1, 2), Q(2, 3), max(ds), min(ds)} - {Q(0)}
            for r in rs:
                tails += 1
                ties += r in ds
                far = [j for j in range(q) if ds[j] >= r]
                nontriv += bool(far) and 8 < D * r
print("offset cases", cases, "| q=D", tight, "| translations", trans, "| tails", tails, "| ties", ties,
      "| nonempty far sets with 8/(D rho)<1", nontriv, "| aliases", alias)
