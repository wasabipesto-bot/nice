# Referee A, PR 344, point (f): the least value of fraction b T Z over Z subset of range b with #Z = 7s
# (b = 10s; fraction is monotone in Z, so #Z = 7s gives the minimum over #Z >= 7s), at b = 10, 20 and T = 1, 2.
# Exhaustive over all 7s-subsets; cell lengths enclosed at 10^-40 (integers), so the minimum is certified
# as an interval [min of lower sums, min of upper sums]. Beside it, H/W for a few N and shifts.
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from itertools import combinations
from fractions import Fraction as F
from gridcheck import cells, digs, S, grid, event, A, B


def run(b, T):
    s = b // 10
    cl, _, _ = cells(b, T)
    bymask = {}
    for (l, h, u, v) in cl:
        w = digs(u, b, T) + digs(v, b, T)
        if len(set(w)) != len(w):
            continue
        m = 0
        for a in w:
            m |= 1 << a
        lo, hi = bymask.get(m, (0, 0))
        bymask[m] = (lo + l, hi + h)
    items = list(bymask.items())
    best_lo = best_hi = None
    arg = None
    for Zt in combinations(range(b), 7 * s):
        zm = 0
        for a in Zt:
            zm |= 1 << a
        lo = hi = 0
        for m, (l, h) in items:
            if m & ~zm == 0:
                lo += l
                hi += h
        if best_hi is None or hi < best_hi:
            best_hi = hi
            arg = Zt
        if best_lo is None or lo < best_lo:
            best_lo = lo
    c = F(200, 99 * S)
    print(f'b={b} T={T}: cells {len(cl)}, good-able masks {len(items)}; min fraction in '
          f'[{float(best_lo * c):.12f}, {float(best_hi * c):.12f}] at Z={set(arg)}')
    Z = set(arg)
    for N in [F(100), F(1000), F(10**4), F(12345, 7)]:
        row = []
        for xi in [F(0), F(1, 3), F(77, 100)]:
            pts = [(F(j) + xi) / N for j in grid(N, xi)]
            H = sum(event(b, T, Z, t) for t in pts)
            row.append(f'{H}/{len(pts)}={H / len(pts):.6f}')
        print(f'   N={float(N):.2f}: H/W at xi=0,1/3,0.77: ' + '  '.join(row))


if __name__ == '__main__':
    for b in [10, 20]:
        for T in [1, 2]:
            run(b, T)
