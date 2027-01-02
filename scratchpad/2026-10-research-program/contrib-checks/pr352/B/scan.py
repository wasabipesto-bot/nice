"""Referee B, pull request 352, point (f): the true largest count error over ALL arcs (every endpoint
convention, i.e. sup over a, l and over f allowed by Arc) for consecutive windows, both q, float64 phases.
For sorted fractional parts x_1 <= ... <= x_n the sup over arcs of |count - l n| is
max_r (n x_r - r) - min_r (n x_r - r) + 1 (circle extreme discrepancy, ties counted with multiplicity).
Float error: phases y <= b, computed to ~1e-16 relative, so fractional parts to ~b*1e-16 < 1e-8 at b <= 2^26;
only a near-tie closer than that could be misordered, changing the value by at most 1 per misordering.
Information only: the bound's range starts near b = 1e14."""
import sys
from math import sqrt, floor

def disc(vals):
    n = len(vals)
    if n == 0:
        return 0.0
    xs = sorted(v - floor(v) for v in vals)
    u = [n * x - r for r, x in enumerate(xs, 1)]
    return max(u) - min(u) + 1

def best_bound(n, b):
    best = None
    for T in range(1, 200):
        v = 11 * n / T + 700 * T**3 * sqrt(b)
        if best is None or v < best[0]:
            best = (v, T)
    return best

for e in range(int(sys.argv[1]), int(sys.argv[2]) + 1):
    b = 2**e
    for q, qq in (("3/2", 1.5), ("2/3", 2 / 3)):
        for name, A, n in (("b/8..b", b // 8, b - b // 8 + 1), ("fast-left", b // 4, (4 * b) // 9 - b // 4 + 1),
                           ("b/2,b/3", b // 2, b // 3), ("b/8+1/2,b/4", b / 8 + 0.5, b // 4)):
            if qq == 1.5:
                vals = [sqrt((A + j) ** 3 / b) for j in range(n)]
            else:
                vals = [((A + j) ** 2 * b) ** (1 / 3) for j in range(n)]
            d = disc(vals)
            bb, T = best_bound(n, b)
            print(f"b=2^{e} q={q} {name:12s} n={n:9d} sup|err|={d:10.1f}  err/sqrt(b)={d/sqrt(b):7.3f}  "
                  f"best any_scale bound={bb:.3e} (T={T}, /n={bb/n:.1f})", flush=True)
