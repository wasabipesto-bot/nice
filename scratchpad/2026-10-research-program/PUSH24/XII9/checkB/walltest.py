#!/usr/bin/env python3
"""Referee B: Theorem W on real digits at the edge of its hypothesis.
For each (G, q, tau) and a few primes M just above 100 G q |tau| (and, as a probe outside the hypothesis, just
below it, and with even q), every digit x with q x^3 = tau (mod m), m = G M: the longest run of consecutive
positions k in [-W, W] with pairwise distinct cube digits D(k) = floor(b {F(k)/m}), F(k) = X C(k,2) + Xk/m + X/m^2,
against the bound M/2 + 1 + G q (6 + sqrt(2M/(G q |tau|))).  Also the exact identities W1 and W3 at random walls.
usage: walltest.py  (prints one line per (G,q,tau,M))"""
import sys, random
from math import sqrt, gcd
from fractions import Fraction as Fr

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

def primes_from(n, k):
    out = []
    while len(out) < k:
        if isprime(n): out.append(n)
        n += 1
    return out

def longest_distinct(G, M, x, W):
    m = G * M; b = m + 1; m3 = m ** 3; X = x ** 3
    # N(k) = X C(k,2) m^2 + X k m + X  mod m^3 ; start at k = -W
    k = -W
    N = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % m3
    last = {}; start = 0; best = 0; bestat = None; idx = 0
    while k <= W:
        d = b * N // m3
        p = last.get(d)
        if p is not None and p >= start: start = p + 1
        last[d] = idx
        if idx - start + 1 > best: best = idx - start + 1; bestat = (k - (idx - start), k)
        # N(k+1) - N(k) = X k m^2 + X m
        N = (N + X * k * m * m + X * m) % m3
        k += 1; idx += 1
    return best, bestat

def F(X, m, k):
    return X * Fr(k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)

def identities(G, M, q, X, tau, trials=20):
    """W1 and W3 exactly at random walls."""
    m = G * M; P = (q * X - tau) // m; assert q * X == P * m + tau
    bad = 0
    inv = pow(tau % M, -1, M)
    S0 = (1 - 2 * P * inv) % M      # tau (S-1) + 2P = 0 mod M
    for _ in range(trials):
        S = S0 + M * random.randint(-5, 5)
        l = (tau * (S - 1) + 2 * P) // M
        assert tau * (S - 1) + 2 * P == l * M
        e0 = 1 if S % 2 else 2
        for e2 in (e0, e0 + 4, e0 + 8):
            e = G * q * e2; k1 = (S + e) // 2; k2 = (S - e) // 2
            dlt = F(X, m, k1) - F(X, m, k2) - Fr(tau * e2, M)
            if dlt.denominator != 1 or dlt.numerator % m: bad += 1
        b = m + 1
        def psi(k): v = Fr(b) * F(X, m, k) / m; return v - (v.numerator // v.denominator)
        for w in (1, 2, 5):
            k0 = (S - G * q * e0) // 2; kw = (S - G * q * (e0 + 4 * w)) // 2
            th = Fr(tau * w, M) * (G * q * (e0 + 2 * w) - 2) - Fr(2 * tau * w, G * M * M)
            d = psi(kw) - psi(k0) - th
            if d.denominator != 1: bad += 1
    return bad

def main():
    random.seed(1)
    cases = []
    for G in (3, 5, 9):
        for q in (1, 3, 5):
            for tau in (1, -2, 3, -G, 2 * G + 1):
                if tau % 3 == 0 and G % 3 == 0 and q % 3 == 0: pass
                cases.append((G, q, tau, 'edge'))
    cases += [(9, 1, 27, 'edge'), (9, 7, 2, 'edge'), (3, 1, 9, 'edge'), (9, 1, 1, 'below'), (3, 1, 1, 'below'),
              (5, 1, 1, 'below'), (9, 2, 1, 'evenq'), (3, 2, 1, 'evenq'), (9, 4, 1, 'evenq'), (3, 4, 3, 'evenq')]
    tot = 0; worst = 0
    for G, q, tau, kind in cases:
        base = 100 * G * q * abs(tau)
        start = {'edge': base, 'below': base // 6, 'evenq': base}[kind]
        for M in primes_from(start, 2):
            if M % 3 == 0 or (M <= G and G % M == 0): continue
            m = G * M
            digs = [x for x in range(1, m) if (q * pow(x, 3, m) - tau) % m == 0]
            if not digs: print('G=%d q=%d tau=%d M=%d %s: no digit' % (G, q, tau, M, kind)); continue
            bnd = M / 2 + 1 + G * q * (6 + sqrt(2 * M / (G * q * abs(tau))))
            W = 2 * M
            res = []
            for x in digs[:8]:
                n, at = longest_distinct(G, M, x, W)
                res.append((n / bnd, n, x, at))
            idb = identities(G, M, q, digs[0] ** 3, tau) if q % 2 else -1
            r = max(res)
            tot += len(res)
            if kind == 'edge': worst = max(worst, r[0])
            print('G=%d q=%d tau=%d M=%d (%s, M/(100Gq|tau|)=%.3f): %d digits, max run/bound = %.4f (run %d, x=%d, at %s), bound %.1f, identity failures %d' % (
                G, q, tau, M, kind, M / base, len(res), r[0], r[1], r[2], r[3], bnd, idb))
            sys.stdout.flush()
    print('digits tested %d; worst ratio within hypothesis %.4f' % (tot, worst))

main()
