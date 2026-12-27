#!/usr/bin/env python3
"""Section 3 of C4-AP.md: in family G (Mx = P^(2s+e) Q^e, My = Q^s) every pair of a prefix of F_x and a zero-window
suffix (y^3 < b^L) has the pinned window 0^s. Exhaustive at the bases and splits given: b P Q [b P Q ...]."""
import sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import root_len, join_window

a = list(map(int, sys.argv[1:]))
for b, P, Q in zip(a[0::3], a[1::3], a[2::3]):
    L = root_len(b)
    s = L // 2
    e = L - 2 * s
    Mx, My = P ** (2 * s + e) * Q ** e, Q ** s
    U = b ** (s + e)
    xs = range(-(-(U // b) // Mx) * Mx, U, Mx)
    ys = [y for y in range(0, b ** s, My) if y ** 3 < b ** L]
    bad = sum(join_window(b, x, y) != [0] * s for x in xs for y in ys)
    print(f"b={b} P={P} Q={Q} s={s} e={e} |F_x|={len(xs)} zero-window suffixes={len(ys)} pairs={len(xs) * len(ys)} "
          f"non-zero windows={bad}")
