#!/usr/bin/env python3
"""XII-15 exp2: Law B' = the wall bound with integer AND half-integral centres (refinement found on the data; NOT in
section 13.4).  For q <= QMAX, tau = centred residue of q x^3 mod m, zeta = (q x^3 - tau)/m, D | m (D < m),
N = m/D, hypothesis 6|tau| q D^2 <= m:
  integer walls (q D >= 2):       s = 2c even,  tau (s - 1) + 2 zeta == 0 (mod N)
  half-integral walls (q D odd >= 3): s = 2c odd, tau (s - 1)/2 + zeta == 0 (mod N)
Bound: (largest gap between consecutive walls, in c) + 4 q D + 5; minimum over (q, D).
Both wall statements were tested directly on real digits (wdtest.py, wdhalf.py) with 0 failures under these
hypotheses; the bound itself is what this module evaluates against exact ends.
usage: lawb2.py JSONL_IN JSONL_OUT   (adds field lawB2 = [bound, q, D, gap])"""
import sys, json, math
from fractions import Fraction

_div = {}


def divisors(n):
    if n in _div: return _div[n]
    ds = [1]; m = n; p = 2; f = {}
    while p * p <= m:
        while m % p == 0: f[p] = f.get(p, 0) + 1; m //= p
        p += 1 if p == 2 else 2
    if m > 1: f[m] = f.get(m, 0) + 1
    for p, e in f.items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    _div[n] = sorted(ds)
    return _div[n]


def progs(t, z, N, qD):
    """wall progressions in c (as (offset Fraction, step int))."""
    out = []
    S = N // math.gcd(t, N)
    gtn = math.gcd(t, N)
    # integer walls: t s == t - 2z (mod N), s even
    if qD >= 2 and (t - 2 * z) % gtn == 0:
        s0 = ((t - 2 * z) // gtn * pow((t // gtn) % S, -1, S)) % S if S > 1 else 0
        if S % 2 == 1:
            if s0 % 2: s0 += S
            out.append((Fraction(s0, 2), S))           # s step 2S -> c step S
        elif s0 % 2 == 0:
            out.append((Fraction(s0, 2), S // 2))
    # half walls: s = 2r + 1, t r == -z (mod N)
    if qD % 2 == 1 and qD >= 3 and (-z) % gtn == 0:
        r0 = ((-z) // gtn * pow((t // gtn) % S, -1, S)) % S if S > 1 else 0
        out.append((Fraction(2 * r0 + 1, 2), S))
    return out


def maxgap(pr):
    if not pr: return None
    P = 1
    for _, st in pr: P = P * st // math.gcd(P, st)
    pts = set()
    for off, st in pr:
        o = off % st
        k = 0
        while o + k * st < P:
            pts.add((o + k * st) % P); k += 1
            if len(pts) > 10000: return None
    pts = sorted(pts)
    gaps = [pts[i + 1] - pts[i] for i in range(len(pts) - 1)] + [pts[0] + P - pts[-1]]
    return max(gaps)


def lawB2(m, x, QMAX=6):
    X = x ** 3; best = None
    for q in range(1, QMAX + 1):
        t = q * X % m
        if 2 * t > m: t -= m
        if t == 0: continue
        z = (q * X - t) // m
        for D in divisors(m):
            if D == m or 6 * abs(t) * q * D * D > m: continue
            g = maxgap(progs(t, z, m // D, q * D))
            if g is None: continue
            bd = float(g) + 4 * q * D + 5
            if best is None or bd < best[0]: best = (bd, q, D, float(g))
    return best


if __name__ == '__main__':
    fi, fo = sys.argv[1], sys.argv[2]
    with open(fo, 'w') as out:
        for ln in open(fi):
            r = json.loads(ln)
            r['lawB2'] = lawB2(r['m'], r['x'])
            out.write(json.dumps(r) + '\n')
