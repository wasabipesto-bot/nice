"""Referee A, PR 356: the units of b = 10^6 where Y(0) = b (x/b)^q is exactly an integer (u = 0)."""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from decimal import Decimal as D
from units import G, Ginv, slope, dep

b = 10 ** 6
z = D(32) / D(b)
for q, xs in (("3/2", [s * s for s in range(450, 661, 10)]), ("2/3", [k ** 3 for k in range(67, 74)])):
    rows = []
    for x in xs:
        Y0 = G(q, b, x)
        assert Y0 == int(Y0), (q, x, Y0)       # exact integer, u = 0
        a0 = slope(q, b, D(x))
        s1 = Ginv(q, b, int(Y0) + 1) - x       # first crossing
        long1 = min(s1, D(1)) >= dep(a0)
        le = 1 - a0 * dep(a0)
        rows.append((x, int(Y0), long1, 0 <= le - z))
        assert long1 and 0 <= le - z           # u = 0: first test accepts with room, Long via r = 0
    print(f"q={q}: {len(rows)} units with Y(0) an integer; all Long via r = 0 and accept(-32/b) = 1;"
          f" first {rows[0]}, last {rows[-1]}")
