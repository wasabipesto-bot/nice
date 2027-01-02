"""Referee B, pull request 372: the ends of the slope range and of the width condition, exactly."""
import importlib.util
import os
from fractions import Fraction as Fr
from math import floor

here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("g", os.path.join(here, "lp_geometry.py"))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)


def run(name, q, B, lo, hi, blist):
    P = floor(lo)
    Q = g.h_floor(q, B, lo)
    isp = g.is_portion(q, B, P, Q, lo, hi)
    line = f"{name}: q={q} B={B} lo={lo} hi={hi} P={P} Q={Q} portion={isp}"
    if isp:
        for b in blist:
            u, v = g.trim_uv(b, P, lo, hi)
            f1 = g.trim_ok(q, B, b, P, lo, hi, u, v)
            f2 = g.cover_ok(q, B, b, P, Q, u, v)
            line += f"\n    b={b}: u,v={u},{v} trim={'ok' if not f1 else f1} cover={'ok' if not f2 else f2} reference={g.reference_ok(q, B, P, Q, lo)}"
    print(line)


# q=2/3, slope exactly 1 at lo (x/B = 8/27), width exactly depth(1) = 61/100
B = 27 * 400
run("2/3, a=1 at lo, width = d(1)", g.TWO3, B, Fr(8 * B, 27), Fr(8 * B, 27) + Fr(61, 100), [4, 10, 100, 10800])
run("2/3, a=1 at lo, width = d(1)-1/10^9 (must not be a portion)", g.TWO3, B, Fr(8 * B, 27), Fr(8 * B, 27) + Fr(61, 100) - Fr(1, 10 ** 9), [4])
# q=3/2, slope exactly 2/3 at lo (x/B = 16/81), width exactly depth(2/3) = 19/25
B = 81 * 125
run("3/2, a=2/3 at lo, width = d(2/3)", g.THREE2, B, Fr(16 * B, 81), Fr(16 * B, 81) + Fr(19, 25), [4, 10, 100, 10125])
# q=3/2, slope exactly 1 at hi (x/B = 4/9)
B = 9 * 1200
hi = Fr(4 * B, 9)
for lo in (hi - Fr(76, 100), hi - Fr(7, 10), hi - Fr(65, 100)):
    run("3/2, slope 1 exactly at hi", g.THREE2, B, lo, hi, [4, 50, 1000])
run("3/2, slope just above 1 at hi (must not be a portion)", g.THREE2, B, hi - Fr(7, 10), hi + Fr(1, 10 ** 9), [4])
# q=2/3, hi = P+1 = B exactly (x/B = 1, slope 2/3 at hi)
B = 10000
run("2/3, hi = B (slope 2/3 at hi)", g.TWO3, B, Fr(B) - Fr(7, 10), Fr(B), [4, 10, 100, 10000])
# bB = 10000 exactly and b = B
run("2/3, bB = 10000 exactly, b = 100 = B", g.TWO3, 100, Fr(60), Fr(60) + Fr(3, 4), [100])
