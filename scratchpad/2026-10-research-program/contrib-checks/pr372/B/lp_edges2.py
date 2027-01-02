"""Referee B, pull request 372: slope exactly 2/3 at an end of a portion (search over B), exact."""
import importlib.util
import os
from fractions import Fraction as Fr
from math import floor
here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("g", os.path.join(here, "lp_geometry.py"))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)
def test(name, q, B, lo, hi, blist):
    P = floor(lo); Q = g.h_floor(q, B, lo)
    if not g.is_portion(q, B, P, Q, lo, hi):
        return False
    res = []
    for b in blist:
        if b > B or b * B < 10000:
            continue
        u, v = g.trim_uv(b, P, lo, hi)
        res.append((b, u, v, g.trim_ok(q, B, b, P, lo, hi, u, v) or "ok", g.cover_ok(q, B, b, P, Q, u, v) or "ok", g.reference_ok(q, B, P, Q, lo)))
    print(f"{name}: B={B} lo={lo} hi={hi} P={P} Q={Q}: {res}")
    return True
n = 0
for k in range(100, 2000):
    B = 81 * k
    if test("3/2, a=2/3 exactly at lo, width = d(2/3)=19/25", g.THREE2, B, Fr(16 * B, 81), Fr(16 * B, 81) + Fr(19, 25), [4, 50, B]):
        n += 1
    if n >= 2: break
n = 0
for B in range(10000, 12000):
    if test("2/3, hi = P+1 = B (slope exactly 2/3 at hi), width 4/5", g.TWO3, B, Fr(B) - Fr(4, 5), Fr(B), [4, 50, B]):
        n += 1
    if n >= 2: break
