"""Referee tl2q-ref: brute-force check of Proposition A (i), (ii) of TL-2Q at b = 14 (depths 1..4) and b = 22 (depths 1..2):
A(v) equals the average over the replaced cube offset c'' of the child count."""
import sys
from fractions import Fraction as F
b, K = int(sys.argv[1]), int(sys.argv[2]); q = b // 2
def dig(x, i): return (x // b ** i) % b
nodes = [(r, frozenset({r * r % b, r ** 3 % b})) for r in range(b) if r * r % b != r ** 3 % b]
bad = checked = 0
for j in range(1, K + 1):
    nxt = []
    for R, Us in nodes:
        r0 = R % b
        c = dig(R * R, j); cp = dig(R ** 3, j)
        P2, P3 = c % 2, cp % 2
        f = [sum(1 for v in range(par, b, 2) if v not in Us) for par in (0, 1)]
        if r0 % 2: A = F(f[P2] * (b - 2 * j - 1), q); offs = range(b)
        else: A = F(2 * f[P2] * (f[P3] - (P2 == P3)), q); offs = range(P3, b, 2)
        tot = 0
        for cpp in offs:
            for t in range(b):
                d2 = (c + 2 * r0 * t) % b; d3 = (cpp + 3 * r0 * r0 * t) % b
                if d2 != d3 and d2 not in Us and d3 not in Us: tot += 1
        avg = F(tot, len(offs)); checked += 1
        if avg != A: bad += 1
        for t in range(b):
            N = R + b ** j * t; x, y = dig(N * N, j), dig(N ** 3, j)
            if x != y and x not in Us and y not in Us: nxt.append((N, Us | {x, y}))
    nodes = nxt
print(f"b={b} depths 1..{K}: nodes checked {checked}, mismatches {bad}")
