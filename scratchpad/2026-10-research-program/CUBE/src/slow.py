#!/usr/bin/env python3
"""Slow exact reference for pcube's diagnostic mode: Python integers only, nothing shared with the C code.
usage: slow.py BASE NLO NHI   -> one line of totals in the names the C log uses."""
import sys
b, lo, hi = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
h = b - 1
t = (b * (b - 1) // 2) % h
R = b ** 12
M = (1 << 64) - 1
cand = s0 = s1 = d1 = exact = rep0 = repmax = repother = csum = 0
hist = [0] * (b + 1)
for n in range(lo, hi + 1):
    if pow(n, 3, h) != t:
        continue
    cand += 1
    c = n ** 3
    f0, f1 = c % R, (c // R) % R
    csum = (csum + ((f0 * 0x9E3779B97F4A7C15) & M) + ((f1 ^ (f1 << 7)) & M)) & M
    ds = []
    x = c
    while x:
        x, d = divmod(x, b)
        ds.append(d)
    assert len(ds) == b, (n, len(ds))
    s0 += len(set(ds[:12])) == 12
    s1 += len(set(ds[:24])) == 24
    d1 += len(set(ds[12:24])) == 12
    k = len(set(ds))
    hist[k] += 1
    if k == b:
        exact += 1
    elif k == b - 1:
        cnt = [ds.count(i) for i in range(b)]
        if max(cnt) == 2 and cnt.count(2) == 1:
            r, m = cnt.index(2), cnt.index(0)
            if (r, m) == (0, b - 1): rep0 += 1
            elif (r, m) == (b - 1, 0): repmax += 1
            else: repother += 1
print(f"cand={cand} s0={s0} s1={s1} exact={exact} rep0={rep0} repmax={repmax} repother={repother} csum={csum} d1={d1} hist={','.join(map(str, hist))}")
