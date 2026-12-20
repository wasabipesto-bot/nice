#!/usr/bin/env python3
"""Exhaustive check of Lemma 3 of DAN12/C2/ASSESSMENT.md (referee's own code).
For b in 2..12, k in 1..3, f in k+1..k+2, e in {2,3}, every r in [0, b^k), N0 in {0, b^f, 7 b^f}:
digit k of n^e over P = {n in [N0, N0+b^f) : n == r mod b^k} equals (c_e + e r0^(e-1) d) mod b, and takes
exactly b/gcd(e r0^(e-1), b) values, each equally often. Also tests the 'every position p < f on each fibre'
clause for p in 0..f-1 (the referee expects it to need k <= p, p >= 1)."""
from math import gcd
from collections import Counter

def dig(x, p, b):
    return (x // b ** p) % b

bad = 0
checked = 0
fibre_fail = Counter()
for b in range(2, 13):
    for k in range(1, 4):
        if b ** (k + 2) > 200000:
            continue
        for f in (k + 1, k + 2):
            for e in (2, 3):
                for r in range(b ** k):
                    r0 = r % b
                    a = e * r0 ** (e - 1)
                    ce = (r ** e // b ** k) % b
                    for N0 in (0, b ** f, 7 * b ** f):
                        P = [n for n in range(N0 + r % b ** k, N0 + b ** f, b ** k)]
                        cnt = Counter()
                        for n in P:
                            d = dig(n, k, b)
                            v = dig(n ** e, k, b)
                            checked += 1
                            if v != (ce + a * d) % b:
                                bad += 1
                            cnt[v] += 1
                        g = gcd(a, b)
                        if len(cnt) != b // g or len(set(cnt.values())) != 1:
                            bad += 1
                    # fibre clause, position p, on each fibre of n mod b^p inside P (N0 = 0)
                    P0 = list(range(r % b ** k, b ** f, b ** k))
                    for p in range(0, f):
                        groups = {}
                        for n in P0:
                            groups.setdefault(n % b ** p, []).append(n)
                        for s, Q in groups.items():
                            a2 = e * (s % b) ** (e - 1)
                            vals = Counter(dig(n ** e, p, b) for n in Q)
                            if len(vals) != b // gcd(a2, b) or len(set(vals.values())) != 1:
                                fibre_fail[("p<k" if p < k else "p>=k", p == 0)] += 1
print(f"main clause: {checked} (n, case) evaluations, failures {bad}")
print("fibre clause failures by (p<k or p>=k, p==0):", dict(fibre_fail))
