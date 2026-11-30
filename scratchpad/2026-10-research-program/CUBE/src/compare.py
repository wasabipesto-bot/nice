#!/usr/bin/env python3
"""CUBE.1: compare the counts with the model by the rules of README.md (fixed 2026-11-30 12:52 UTC).
Exact hits: E3(b) = N(b)(b-1) b!/b^b beta(b), the conjecture's formula (bounds.py).
One-repeat near misses, computed after the count (labelled so in the write-up): the same model made exact for the
class: low three digits from the true distribution of t^3 mod b^3, the other b-3 digits uniform with a nonzero
leading digit, conditioned on the digit-sum class by the factor b-1. Classes: 'rep0' = two 0s and no b-1,
'repmax' = two (b-1)s and no 0."""
import sys
from fractions import Fraction
from math import factorial, sqrt
from collections import Counter
sys.path.insert(0, __file__.rsplit('/', 1)[0])
import bounds

def arrangements(multiset, b):
    """arrangements of a multiset (Counter over digits) into its positions with a nonzero first digit"""
    n = sum(multiset.values())
    def perms(ms):
        r = factorial(sum(ms.values()))
        for v in ms.values():
            r //= factorial(v)
        return r
    total = perms(multiset)
    if multiset.get(0, 0) > 0:
        ms = Counter(multiset); ms[0] -= 1
        total -= perms(+ms)
    return total

def class_prob(b, target):
    """P(the b digits form the multiset `target`) under: low three digits = those of t^3 mod b^3 for uniform t,
    the upper b-3 digits uniform among strings with a nonzero leading digit"""
    m = b ** 3
    pat = Counter()
    for t in range(m):
        c = pow(t, 3, m)
        pat[(c % b, (c // b) % b, c // (b * b))] += 1
    denom = (b - 1) * b ** (b - 4)
    p = Fraction(0)
    cache = {}
    for d, k in pat.items():
        rest = Counter(target); ok = True
        for x in d:
            if rest[x] == 0: ok = False; break
            rest[x] -= 1
        if not ok: continue
        key = tuple(sorted((+rest).items()))
        if key not in cache: cache[key] = arrangements(+rest, b)
        p += Fraction(k, m) * Fraction(cache[key], denom)
    return p

obs = {  # exact, rep0, repmax: from verify_hits.py on the full logs
    26: (369, 161, 221), 27: (97, 69, 56), 28: (1743, 816, 976), 30: (509, 220, 271)}
rows = []
for b in (26, 27, 28, 30):
    N = bounds.count(b)
    E = float(N * (b - 1) * Fraction(factorial(b), b ** b) * bounds.beta(b))
    pan = Counter(range(b))
    r0 = Counter(range(b)); r0[0] += 1; del r0[b - 1]
    rm = Counter(range(b)); rm[b - 1] += 1; del rm[0]
    Epan = float(N * (b - 1) * class_prob(b, pan))
    E0 = float(N * (b - 1) * class_prob(b, r0))
    Em = float(N * (b - 1) * class_prob(b, rm))
    rows.append((b, N, E, Epan, E0, Em) + obs[b])
def z(o, e): return (o - e) / sqrt(e)
print("base | candidates | exact obs | E3 (conjecture) | ratio | z | E exact (nonzero lead) | rep0 obs/exp | repmax obs/exp | one-repeat obs/exp ratio z")
for b, N, E, Epan, E0, Em, x, a, c in rows:
    print(f"{b} | {N:,} | {x:,} | {E:,.2f} | {x/E:.3f} | {z(x,E):+.2f} | {Epan:,.2f} | {a:,}/{E0:,.1f} = {a/E0:.3f} ({z(a,E0):+.2f}) | {c:,}/{Em:,.1f} = {c/Em:.3f} ({z(c,Em):+.2f}) | {a+c:,}/{E0+Em:,.1f} = {(a+c)/(E0+Em):.3f} ({z(a+c,E0+Em):+.2f})")
for label, sel in (("27+28+30", (27, 28, 30)), ("26..30", (26, 27, 28, 30))):
    R = [r for r in rows if r[0] in sel]
    S = sum(r[6] for r in R); E = sum(r[2] for r in R)
    T = sum(r[7] + r[8] for r in R); ET = sum(r[4] + r[5] for r in R)
    T0 = sum(r[7] for r in R); E0 = sum(r[4] for r in R); Tm = sum(r[8] for r in R); Em = sum(r[5] for r in R)
    print(f"{label}: S={S:,} E={E:,.2f} ratio {S/E:.4f} z={z(S,E):+.2f} | T={T:,} crude T/E={T/E:.4f} (z={z(T,E):+.2f}) refined ET={ET:,.1f} T/ET={T/ET:.4f} (z={z(T,ET):+.2f}) | rep0 {T0:,}/{E0:,.1f}={T0/E0:.3f} ({z(T0,E0):+.2f}) repmax {Tm:,}/{Em:,.1f}={Tm/Em:.3f} ({z(Tm,Em):+.2f}) | (S+T)/(E+ET)={(S+T)/(E+ET):.4f} z={z(S+T,E+ET):+.2f} ; crude (S+T)/2E={(S+T)/(2*E):.4f}")
E = sum(r[2] for r in rows if r[0] != 26); S = sum(r[6] for r in rows if r[0] != 26); s = sqrt(E)
print(f"rules: on the model if {E-2*s:,.0f} <= S <= {E+2*s:,.0f}; deficit if S < {E-3*s:,.0f}; conjecture window {0.9*2338.1:,.0f}..{1.1*2338.1:,.0f}; S = {S:,} -> {'ON THE MODEL' if abs(S-E) <= 2*s else ('DEFICIT' if S < E-3*s else 'UNDECIDED')}")
