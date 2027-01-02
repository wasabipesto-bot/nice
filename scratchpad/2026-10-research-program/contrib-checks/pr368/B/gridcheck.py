"""Referee B, PR 368: cross-check of the Supports decision of objects.py.
The decision uses the candidates s = 0 and the integer crossings of the slow-unit graph; here a grid of
400 further s values is added and the best margins compared (the grid may never beat the candidates by more
than rounding, and the decisions must agree)."""
import random
import sys
from fractions import Fraction as Fr

import objects as O

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 3)
agree = worse = 0
maxgain = None
for (b, B) in [(100, 100), (216, 216), (50, 200)]:
    m = b * B
    for q in (Fr(3, 2), Fr(2, 3)):
        p = O.inv(q)
        for k in rng.sample(range(m // 8, m - 1), 60):
            a0, m0 = O._supports_slow(q, m, k, 0)
            a1, m1 = O._supports_slow(q, m, k, 400)
            agree += (a0 == a1)
            g = m1 - m0
            maxgain = g if maxgain is None or g > maxgain else maxgain
print("units", 6 * 60, "decisions agree", agree, "max (grid best - candidate best) %.3e" % maxgain)
