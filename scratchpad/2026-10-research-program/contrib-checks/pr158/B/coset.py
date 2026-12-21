#!/usr/bin/env python3
# Referee B, PR 158: direct test of the coset lemma of NOTES §2 on small bases.
# For every b in the list, every depth i, every n mod b^(i+1): compute the class (v_p capped at
# (i+1)e_p, i.e. final depth k = i+1), D, t, sigma. If t <= i: check that
#   (a) the low i digits of n^2 and the low i - sigma digits of n^3 depend only on n mod J (J = b^i/D),
#   (b) inside each coset n = r + J u (u mod b^(i+1)/J), the new square digit d_i(n^2) takes every value
#       of Z/b equally often (u mod b uniform and the map bijective).
import sys
from collections import defaultdict
def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
def dig(x, b, m): return tuple((x // b ** j) % b for j in range(m))
bad = 0; checked = 0
for b in [int(x) for x in sys.argv[1:]]:
    fac = factor(b)
    i = 1
    while b ** (i + 1) <= 300000:
        k = i + 1; mod = b ** k
        cos = defaultdict(list)
        for n in range(mod):
            vs = {}
            for p, e in fac.items():
                v = 0; m = n
                while v < k * e and m % p == 0: m //= p; v += 1
                vs[p] = v
            mx = max((2 * vs[p] + 2 * (p == 2)) // fac[p] for p in fac)
            t = min(k, 1 + mx)
            if t > i: continue
            sig = 1 if (b % 2 == 0 and vs[2] == 0) else 0
            Dd = 1
            for p in fac: Dd *= p ** (vs[p] + (p == 2))
            J = b ** i // Dd
            assert b ** i % Dd == 0
            key = (tuple(sorted(vs.items())), n % J)
            cos[key].append((n, sig))
        for key, lst in cos.items():
            sig = lst[0][1]
            olds = {dig(n * n, b, i) + dig(n ** 3, b, i - sig) for n, _ in lst}
            new = defaultdict(int)
            for n, _ in lst: new[(n * n // b ** i) % b] += 1
            checked += 1
            if len(olds) != 1 or len(new) != b or len(set(new.values())) != 1:
                bad += 1
                if bad < 10: print("FAIL b=%d i=%d key=%s olds=%d newvals=%d" % (b, i, key, len(olds), len(new)))
        i += 1
print("cosets checked", checked, "failures", bad)
