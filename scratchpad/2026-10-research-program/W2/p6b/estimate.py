#!/usr/bin/env python3
"""Cost estimate for general certificates (report's gen2.py) on 101 <= b <= 809 from measured per-class times.
Fits log(time per class) = a + k log b by least squares, then sums c(b) * (number of root classes of b) over the
admissible b in the range; also with k fixed to 4 and 5 (same value at the largest measured base).
Usage: estimate.py lo hi b1:t1 b2:t2 ...   (t = seconds per class)"""
import math
import sys

lo, hi = int(sys.argv[1]), int(sys.argv[2])
pts = [tuple(map(float, a.split(":"))) for a in sys.argv[3:]]
xs = [math.log(b) for b, _ in pts]
ys = [math.log(t) for _, t in pts]
xm, ym = sum(xs) / len(xs), sum(ys) / len(ys)
k = sum((x - xm) * (y - ym) for x, y in zip(xs, ys)) / sum((x - xm) ** 2 for x in xs)
a = ym - k * xm
counts = []
for b in range(lo, hi + 1):
    if b % 5 == 1 or b % 4 == 3:
        continue
    m = b - 1
    t = b * (b - 1) // 2 % m
    counts.append((b, sum(1 for r in range(m) if (r * r * (r + 1) - t) % m == 0)))
bmax, tmax = max(pts)
for label, kk, aa in (("fit", k, a), ("k=4", 4.0, math.log(tmax) - 4 * math.log(bmax)),
                      ("k=5", 5.0, math.log(tmax) - 5 * math.log(bmax))):
    tot = sum(c * math.exp(aa + kk * math.log(b)) for b, c in counts)
    print(f"{label}: exponent {kk:.2f}, per class at b={hi}: {math.exp(aa + kk * math.log(hi)):.0f} s, "
          f"total {tot:.0f} s = {tot / 3600:.0f} core-hours = {tot / 86400:.1f} core-days "
          f"({sum(c for _, c in counts)} classes)")
