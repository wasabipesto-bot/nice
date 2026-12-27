#!/usr/bin/env python3
"""Prefix side of TZ3 against the random-digit model at small bases (C4-AP.md section 4 (d)).
E0 from the (Y0) search with P1; for x in F_x (all, or 3,000 at random): 0 in D(x), D duplicate-free, D duplicate-free
inside Z0 = [1, b) minus set(E0); the model share for each x is (b)_k/b^k resp. (b-2s-1)_k/b^k with k = |D(x)|.
Usage: b P1 P2 Q [b P1 P2 Q ...]"""
import sys
import random
from math import prod
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import D_list
from tz3 import exact
from tz_check import y0_search

rng = random.Random(11)
a = list(map(int, sys.argv[1:]))
for b, P1, P2, Q in zip(a[0::4], a[1::4], a[2::4], a[3::4]):
    L, s, e, Mx, My, lo, hi, C = exact(b, P1, P2, Q)
    found, nodes, _, _ = y0_search(b, P1, s, 200000)
    if found is None:
        print(f"b={b}: no (Y0) class found")
        continue
    E0 = set(d for pr in found[1] for d in pr)
    js = range(lo, hi + 1) if hi - lo + 1 <= 3000 else [rng.randint(lo, hi) for _ in range(3000)]
    n = z0 = df = good = 0
    m_df = m_good = m_z0 = 0.0
    for j in js:
        D = D_list(b, Mx * j)
        k = len(D)
        n += 1
        z0 += 0 in D
        df += len(set(D)) == k
        good += len(set(D)) == k and not (set(D) & (E0 | {0}))
        m_z0 += 1 - (1 - 1 / b) ** k
        m_df += prod((b - i) / b for i in range(k))
        m_good += prod((b - 2 * s - 1 - i) / b for i in range(k))
    print(f"b={b} P1={P1} P2={P2} Q={Q} s={s} e={e} |F_x|={hi - lo + 1} tested={n}: 0 in D {z0} (model {m_z0:.0f}); "
          f"duplicate-free {df} (model {m_df:.1f}); duplicate-free inside Z0 {good} (model {m_good:.2f})")
