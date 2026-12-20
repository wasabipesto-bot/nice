#!/usr/bin/env python3
"""PR 108 referee B: classify every digit printed by `ends` (lines 'D x=... J=... K=...') at prime P.
usage: classify.py P out_P.txt
For even x = 2y: smallest Q <= 15 with |Q y^3 mod 8P|_c <= 40 (t), gcd(Q, A) with QY = 8PA + t,
membership in the ten rows of PR108 §3.2 and in s = 4.  Odd x: smallest odd q with |q x^3 mod 4P|_c <= 310.
Prints each digit's longer end as a fraction of P, and the maximum outside K8 per class."""
import sys, re
from math import gcd
P = int(sys.argv[1]); m = 8 * P
ROWS = {(2, 10), (2, 14), (2, 8), (4, 4), (4, 12), (4, 8), (6, 2), (6, 10), (6, 14), (6, 8)}
def c(v, n):
    v %= n
    return v - n if v > n // 2 else v
best = {}
for line in open(sys.argv[2]):
    if not line.startswith('D '): continue
    d = dict(kv.split('=') for kv in line.split()[1:])
    x, J, K, ink8 = int(d['x']), int(d['J']), int(d['K']), d['inK8'] == '1'
    s = x * x % m
    if x % 2 == 0:
        y = x // 2; Y = y ** 3; cls = 'even, no (Q<=15,|t|<=40)'
        for Q in range(1, 16):
            t = c(Q * Y, 8 * P)
            if t != 0 and abs(t) <= 40:
                A = (Q * Y - t) // (8 * P)
                row = (Q, abs(t)) in ROWS and gcd(Q, A) == 1
                cls = 'even Q=%d t=%d gcdQA=%d y%s%s%s' % (Q, t, gcd(Q, A), 'odd' if y % 2 else 'even',
                                                     ' ROW' if row else '', ' s=4' if s == 4 else '')
                break
    else:
        cls = 'odd, none'
        for q in range(1, 16, 2):
            t = c(q * x ** 3, 4 * P)
            if abs(t) <= 310:
                cls = 'odd q=%d tau=%d' % (q, t); break
    if ink8: cls = 'K8 ' + cls
    e = max(J, K)
    print('x=%d J=%d (%.4fP) K=%d (%.4fP) g=%d s=%d  %s' % (x, J, J / P, K, K / P, gcd(s, m), s, cls))
    key = cls.split(' gcdQA')[0] if not ink8 else 'K8'
    if e > best.get(key, (0,))[0]: best[key] = (e, x)
print('--- longest end per class (fraction of P):')
for k, (e, x) in sorted(best.items(), key=lambda z: -z[1][0]):
    print('  %-40s %.5f  (end %d at x=%d)' % (k, e / P, e, x))
