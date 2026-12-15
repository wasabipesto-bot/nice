#!/usr/bin/env python3
"""XII-14: small-base probe of the high and low ends (exact, from the closed forms of XII5 Lemma 1).
  python3 -I wallprobe.py d P [minfrac]
For every digit x (P !| x) of b = d*P + 1 whose low run or high run of distinct digits reaches minfrac*P, print
the first collision: which two positions and kinds (S = square, C = cube) coincide."""
import sys
from math import gcd, comb
def run(d, P, minfrac):
    m = d * P; b = m + 1; m2 = m * m; m3 = m2 * m
    Lmax = (b + 4) // 5
    out = []
    for x in range(1, m):
        if x % P == 0: continue
        X = x ** 3; q2, s = divmod(x * x, m)
        for side in 'JK':
            seen = {}
            hit = None
            for j in range(1, Lmax):
                if side == 'K':
                    N = (q2 + (j - 1) * s) % m; y = N + (1 if N + s >= m else 0)
                    R = X * (1 + (j - 1) * m + comb(j - 1, 2) * m2) % m3
                else:
                    N = ((j + 1) * s - q2 - 1) % m; y = N + (1 if N >= s else 0)
                    k = -j - 1
                    R = X * (1 + k * m + (k * (k - 1) // 2) * m2) % m3
                    R = (-R) % m3 if False else R
                c = b * R // m3
                for kind, v in (('S', y), ('C', c)):
                    if v in seen:
                        hit = (j, kind, seen[v]); break
                    seen[v] = (j, kind)
                if hit: break
            if hit and hit[0] >= minfrac * P:
                out.append((hit[0], x, side, hit))
    out.sort(reverse=True)
    for (e, x, side, hit) in out[:40]:
        g = gcd(x * x, m)
        print('d=%d P=%d x=%d %s first collision at j=%d (%.3f P): %s%d = %s%d  (gap %d)  g=%d x^3 mod gm=%d' % (
            d, P, x, side, hit[0], hit[0] / P, hit[1], hit[0], hit[2][1], hit[2][0], hit[0] - hit[2][0], g,
            ((X + g * m // 2) % (g * m)) - g * m // 2))
run(int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3]) if len(sys.argv) > 3 else 0.5)
