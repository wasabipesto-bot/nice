#!/usr/bin/env python3
"""Largest one-key classes of alive entries on complete valid lists (C4-AP.md section 4).

Key of a prefix: (set D(x), x mod b-1), alive = D(x) duplicate-free and [xB, xB+B-1] meets [n_lo, n_hi).
Key of a suffix: (set E(y), y mod b-1), alive = E(y) duplicate-free.
A single-mask rectangle lies in one prefix class and one suffix class, so its smaller side is at most
min(largest prefix class, largest suffix class): an exact upper bound. Usage: classes.py b [b ...]
"""
import sys
import time
from collections import Counter
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import root_len, valid_ranges, n_bounds, D_list, E_list

for b in map(int, sys.argv[1:]):
    t0 = time.time()
    L = root_len(b)
    s = L // 2
    B = b ** s
    m = b - 1
    X, Y = valid_ranges(b)
    nlo, nhi = n_bounds(b)
    cx, cy = Counter(), Counter()
    ax = ay = 0
    for x in X:
        if x * B + B - 1 < nlo or x * B >= nhi:
            continue
        D = D_list(b, x)
        if len(set(D)) == len(D):
            ax += 1
            cx[(sum(1 << d for d in D), x % m)] += 1
    for y in Y:
        E = E_list(b, y)
        if len(set(E)) == len(E):
            ay += 1
            cy[(sum(1 << d for d in E), y % m)] += 1
    mx = max(cx.values(), default=0)
    my = max(cy.values(), default=0)
    print(f"b={b} s={s} alive_x={ax} alive_y={ay} prefix_classes={len(cx)} largest={mx} "
          f"suffix_classes={len(cy)} largest={my} SM_min_side<={min(mx, my)} secs={time.time() - t0:.0f}", flush=True)
