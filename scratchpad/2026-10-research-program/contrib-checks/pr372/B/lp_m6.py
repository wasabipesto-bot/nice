"""Referee B, pull request 372: mutant M6 (Portion.slopes required at lo only), corrected generator.
q=3/2: the band [2/3,1] is left at x/B = 4/9 (slope increasing), so the parent is put across 4B/9.
q=2/3: slope decreasing; band at lo plus hi <= P+1 <= B (Row) keeps x/B <= 1: the mutant has room."""
import importlib.util
import os
import random
from fractions import Fraction as Fr
from math import floor

here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("g", os.path.join(here, "lp_geometry.py"))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)
random.seed(376)
B, b = 20000, 50
q = g.THREE2
P0 = floor(B * Fr(4, 9))          # 8888, and 4B/9 = 8888.88...
found = None
for _ in range(20000):
    lo = P0 + Fr(random.randint(0, 300), 1000)
    hi = lo + Fr(random.randint(610, 999), 1000)
    if hi > P0 + 1:
        continue
    Q = g.h_floor(q, B, lo)
    if g.is_portion(q, B, P0, Q, lo, hi, drop=("slopes",)) and not g.is_portion(q, B, P0, Q, lo, hi):
        u, v = g.trim_uv(b, P0, lo, hi)
        f = g.cover_ok(q, B, b, P0, Q, u, v)
        if "slopes" in f:
            found = (P0, Q, lo, hi, u, v, f)
            break
print("M6 q=3/2 slope band only at lo:", ("Cover.slopes FAILS at P=%d Q=%d lo=%s hi=%s u,v=%d,%d fails=%s" % found) if found else "no instance")
# q=2/3: exhaustive-ish sample that the mutant cannot fail under Row
q = g.TWO3
bad = 0
n = 0
for _ in range(3000):
    c = g.rand_portion(q, B, tries=50)
    if c:
        n += 1
        P, Q, lo, hi = c
        if not (g.slope_in(q, Fr(hi) / B)):
            bad += 1
print(f"M6 q=2/3: band at lo and hi <= P+1 <= B give the band at hi in {n - bad} of {n} (room, provable: slope decreasing, x/B <= 1)")
