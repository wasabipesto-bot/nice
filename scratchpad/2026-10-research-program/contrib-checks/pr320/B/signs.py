#!/usr/bin/env python3
"""PR 320 referee B: the sign identity behind `separate`, by exhaustive exact enumeration.

Own code, written from the definitions (TRANSFER.md §4; Bins.ok, apart, signs, allowed as printed).
For alphabets D = {0..k-1}, every forbidden set F, all lengths n, l with n + l <= L (empty words included),
all words x in D^n, y in D^l:
  clean_F(x, y) = [ok_F x][ok_F y][apart x y]
  (A) common colouring:  2^(n+l) * mean_sigma G_sigma(x) Phi_sigma(y)  == clean   (must hold)
  (B) Lean's tree (multiplicity form of Bins.signs / Bins.single):
      [ok x][ok y] * prod_d single(cx_d, cy_d) * 2^(n+l) == clean               (must hold)
  (C) independent colourings: 2^(n+l) * mean_sigma mean_tau G_sigma(x) Phi_tau(y) vs clean (control: must differ)
  (D) common colouring WITHOUT the [ok] factors inside G, Phi, multiplied by [ok x][ok y] afterwards is the same as
      (A); WITHOUT any ok factor: 2^(n+l) mean_sigma prod[+]prod[-] vs [apart]  (differs on words with repeats)
All arithmetic in Fractions.
"""
import itertools, sys
from fractions import Fraction as Fr

try:
    import resource
    resource.setrlimit(resource.RLIMIT_CPU, (240, 240))
except Exception:
    pass

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
LMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 4
assert KMAX <= 5 and LMAX <= 5  # size limit

def ok(F, w):
    return len(set(w)) == len(w) and all(a not in F for a in w)

def apart(x, y):
    return not (set(x) & set(y))

def clean(F, x, y):
    return 1 if (ok(F, x) and ok(F, y) and apart(x, y)) else 0

def passf(k):
    return Fr(1) if k == 0 else Fr(2, 2 ** k)

def missf(k):
    return Fr(1) if k == 0 else Fr(0)

def single(a, b):
    return (passf(a) * missf(b) + missf(a) * passf(b)) / 2

stats = dict(cases=0, A_fail=0, B_fail=0, C_diff=0, D_diff=0, single_fail=0)
examples = {}

# Bins.single identity: single(a,b) == (0 if a>0 and b>0 else 1)/2^(a+b)
for a in range(8):
    for b in range(8):
        want = Fr(0 if (a > 0 and b > 0) else 1, 2 ** (a + b))
        if single(a, b) != want:
            stats['single_fail'] += 1

for k in range(0, KMAX + 1):
    D = list(range(k))
    colourings = list(itertools.product((1, -1), repeat=k))
    subsets = [frozenset(s) for r in range(k + 1) for s in itertools.combinations(D, r)]
    for F in subsets:
        for n in range(0, LMAX + 1):
            for l in range(0, LMAX + 1 - n):
                for x in itertools.product(D, repeat=n):
                    okx = ok(F, x)
                    for y in itertools.product(D, repeat=l):
                        oky = ok(F, y)
                        c = clean(F, x, y)
                        stats['cases'] += 1
                        # (A) common colouring, ok inside
                        tot = Fr(0)
                        totnok = Fr(0)
                        for s in colourings:
                            g = 1 if all(s[a] == 1 for a in x) else 0
                            f = 1 if all(s[a] == -1 for a in y) else 0
                            totnok += g * f
                            if okx and oky:
                                tot += g * f
                        nc = len(colourings)
                        A = Fr(2 ** (n + l)) * tot / nc
                        if A != c:
                            stats['A_fail'] += 1
                            examples.setdefault('A', (k, sorted(F), x, y, A, c))
                        # (B) Lean tree
                        prod = Fr(1)
                        for d in D:
                            prod *= single(x.count(d), y.count(d))
                        B = (1 if okx else 0) * (1 if oky else 0) * prod * 2 ** (n + l)
                        if B != c:
                            stats['B_fail'] += 1
                            examples.setdefault('B', (k, sorted(F), x, y, B, c))
                        # (C) independent colourings: factorises
                        gx = Fr(sum(1 for s in colourings if all(s[a] == 1 for a in x)), nc)
                        fy = Fr(sum(1 for s in colourings if all(s[a] == -1 for a in y)), nc)
                        C = Fr(2 ** (n + l)) * (gx if okx else 0) * (fy if oky else 0)
                        if C != c:
                            stats['C_diff'] += 1
                            examples.setdefault('C', (k, sorted(F), x, y, C, c))
                        # (D) no ok factor at all, compared with [apart]
                        Dv = Fr(2 ** (n + l)) * totnok / nc
                        if Dv != (1 if apart(x, y) else 0):
                            stats['D_diff'] += 1
                            examples.setdefault('D', (k, sorted(F), x, y, Dv, 1 if apart(x, y) else 0))

print("alphabet sizes 0..%d, n + l <= %d, all forbidden sets, all words (empty included)" % (KMAX, LMAX))
for key, v in stats.items():
    print(key, v)
for key, v in sorted(examples.items()):
    print("example", key, "k=%d F=%s x=%s y=%s value=%s clean=%s" % v)
print("DONE")
