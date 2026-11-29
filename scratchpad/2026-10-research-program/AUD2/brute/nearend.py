#!/usr/bin/env python3
"""nearend.py <b> <span>: the aligned intervals of <span> n nearest each end of the range (geometric scan: offsets
round(1.5^t) + 7t + 1 intervals from the end (not powers of two: at
base 64 those are n with digits mostly 0), then refined linearly back toward the end between the last two) with at least
half their blocks' certificates free of repeats, i.e. the survivor-bearing intervals closest to each end."""
import sys
from bf import brange, blocks, cert_valid
b, span = int(sys.argv[1]), int(sys.argv[2])
start, end = brange(b)
i0, i1 = -(-start // span), end // span  # whole intervals [i0, i1)
def ok(k):
    rows = blocks(b, k * span, (k + 1) * span)
    return 2 * sum(cert_valid(b, j2, j3, a) for j2, j3, a, _ in rows) >= len(rows)
for side in ("low", "high"):
    idx = (lambda j: i0 + j) if side == "low" else (lambda j: i1 - 1 - j)
    t, prev, j = 0, 0, 1
    while not ok(idx(j)):
        t += 1
        prev, j = j, round(1.5 ** t) + 7 * t + 1
        assert idx(j) >= i0 and idx(j) < i1
    # refine: binary-style search for a smaller offset that is valid (not exhaustive; validity is not monotone)
    lo, hi = prev, j
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if ok(idx(mid)):
            hi = mid
        else:
            lo = mid
    k = idx(hi)
    print(f"{side}: offset {hi} intervals from the end, k {k} lo {k * span} hi {(k + 1) * span}")
