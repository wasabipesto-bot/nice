#!/usr/bin/env python3
"""Reading A, XII-16: my own implementation of Theorem B' (cases (i)-(iv), r and r' of Proposition 6),
tested (1) against the longest window of distinct exact cube digits of real digits, (2) against the exact long
ends of PUSH24/XII11/data/elines_1001_1e6.txt.
Usage: lawb.py win m1 m2 ...   |   lawb.py data FILE"""
import sys, gzip
from fractions import Fraction as Fr
from math import gcd, floor

def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1 if p == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def divisors_f(f):
    ds = [1]
    for p, e in f.items():
        ds = [d * p**i for d in ds for i in range(e + 1)]
    return ds

def centred(a, n):
    a %= n
    if 2 * a > n: a -= n
    return a

def rr(m, N, tau_abs, qD):
    b = m + 1
    om = abs(centred(4 * tau_abs * qD, N)); a = Fr(4 * tau_abs * b, m)
    r = 1 if (om >= a or om == 0) else floor(a / om) + 1
    om2 = abs(centred(tau_abs * qD, N)); a2 = Fr(2 * tau_abs * b, m)
    if om2 >= a2 or om2 == 0: r2 = 1
    else:
        f = floor(a2 / om2); r2 = f + 1 if (f + 1) % 2 else f + 2
    return r, r2

def bprime(m, divs, g, Q, tau_abs, A):
    """all bounds B of Theorem B' (cases i-iv) over divisors D with N >= Nmin; returns list (B, case, D)"""
    u = tau_abs // g; assert u * g == tau_abs
    Nmin = 2 * (4 * tau_abs + 2) ** 2
    out = []
    for D in divs:
        N = m // D
        if N < Nmin: continue
        N0 = N // gcd(N, g); qD = Q * D
        r, r2 = rr(m, N, tau_abs, qD)
        lI = 6 * r * qD; lH = 3 * r2 * qD
        odd = qD % 2 == 1
        if gcd(N0, 2 * u) == 1:
            out.append((Fr(N0) + lI, 'i', D))
            if odd: out.append((Fr(N0, 2) + max(lI, lH), 'ii', D))
        if gcd(N0, u) == 1 and odd:
            out.append((Fr(N0) + lH, 'iii', D))
        if u % 4 == 2 and N0 % 4 == 0 and gcd(N0, u) == 2:
            if A % 2 == 1: out.append((Fr(N0, 4) + lI, 'iv-I', D))
            elif odd: out.append((Fr(N0, 2) + lH, 'iv-H', D))
    return out

def reps(m, x, Qs=(1, 2, 3)):
    """(g, Q, |tau|, A) for the centred representative and its two neighbours"""
    g = gcd(x * x, m); X = x**3; res = []
    for Q in Qs:
        t0 = centred(Q * X, g * m)
        for t in (t0, t0 - g * m, t0 + g * m):
            if t == 0: continue
            A = (Q * X - t) // (g * m); assert Q * X == g * m * A + t
            res.append((g, Q, abs(t), A))
    return res

def window_test(m):
    b = m + 1; M3 = m**3
    divs = divisors_f(factor(m))
    W = m
    nd = 0; viol = []; worst = 0
    for x in range(1, m):
        cands = []
        for (g, Q, ta, A) in reps(m, x):
            if 2 * (4 * ta + 2) ** 2 > m: continue
            bs = bprime(m, divs, g, Q, ta, A)
            if bs: cands.append((min(bs)[0], (g, Q, ta, A), min(bs)))
        if not cands: continue
        Bmin, cls, info = min(cands)
        X = x**3
        last = {}; start = -W; best = 0
        for k in range(-W, W + 1):
            z = (b * ((X * (k * (k - 1) // 2) * m * m + X * k * m + X) % M3)) // M3
            if z in last and last[z] >= start: start = last[z] + 1
            last[z] = k
            best = max(best, k - start + 1)
        nd += 1
        worst = max(worst, Fr(best) / Bmin)
        if best > Bmin: viol.append((m, x, best, float(Bmin), cls, info))
    return nd, viol, worst

def data_test(path):
    cache = {}
    n = nb = 0; viol = []; worst = (0, None); hist = {}
    with open(path) as fh:
        for line in fh:
            p = line.split()
            if len(p) < 5 or p[0] != 'E': continue
            b, x, side, e = int(p[1]), int(p[2]), p[3], int(p[4])
            m = b - 1
            if x < 1 or x > m - 1: continue
            if m not in cache: cache[m] = divisors_f(factor(m))
            n += 1
            bs = []
            for (g, Q, ta, A) in reps(m, x):
                for B in bprime(m, cache[m], g, Q, ta, A):
                    bs.append((B[0] + (6 if side == 'K' else 0), (g, Q, ta), B[1], B[2]))
            if not bs: continue
            nb += 1
            best = min(bs)
            ratio = Fr(e) / best[0]
            if ratio > worst[0]: worst = (ratio, (b, x, side, e, float(best[0]), best[1:]))
            if e > best[0]: viol.append((b, x, side, e, float(best[0]), best[1:]))
    return n, nb, viol, worst

if __name__ == '__main__':
    if sys.argv[1] == 'win':
        tot = 0
        for m in map(int, sys.argv[2:]):
            nd, viol, worst = window_test(m)
            tot += nd
            print('m', m, 'digits tested', nd, 'violations', len(viol), 'max window/B %.4f' % float(worst), flush=True)
            for v in viol[:5]: print('  VIOL', v)
        print('total digits', tot)
    else:
        n, nb, viol, worst = data_test(sys.argv[2])
        print('records', n, 'with a B-prime bound', nb, 'violations', len(viol))
        print('largest end/bound', float(worst[0]), worst[1])
        for v in viol[:20]: print('  VIOL', v)
