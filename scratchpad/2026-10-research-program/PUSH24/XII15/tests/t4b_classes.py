#!/usr/bin/env python3
"""XII-15 test 4b: the long ends of the data file whose class is NOT one of the 15 classes of (S+): list them (expected: small m only)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t4_data import classify
SPLUS = {(2, 1, 8), (2, 4, 4), (3, 1, 9), (4, 1, 8), (4, 1, 16), (4, 2, 16), (5, 1, 25), (6, 1, 36), (7, 1, 49), (8, 1, 64),
         (9, 1, 27), (9, 1, 54), (9, 2, 27), (9, 2, 54), (9, 3, 27)}
n = 0; out = []; cnt = {}
for line in open(sys.argv[1]):
    p = line.split()
    if len(p) != 5: continue
    b, x, end, val = int(p[1]), int(p[2]), p[3], int(p[4]); m = b - 1
    if val < -(-m // 10): continue
    g, reps = classify(m, x)
    n += 1
    keys = [(g, Q, abs(u) * g) for (Q, u) in reps]
    hit = [k for k in keys if k in SPLUS]
    if hit: cnt[hit[0]] = cnt.get(hit[0], 0) + 1
    else: out.append((m, x, end, val, round(val / m, 4), keys))
print('long ends: %d; in a class of (S+): %d, by class %s' % (n, n - len(out), sorted(cnt.items())))
print('outside (S+): %d' % len(out))
for o in out: print('  ', o)
print('largest m with a long end outside (S+):', max(o[0] for o in out) if out else None)
