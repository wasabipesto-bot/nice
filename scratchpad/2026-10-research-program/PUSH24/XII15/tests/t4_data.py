#!/usr/bin/env python3
"""XII-15 test 4: the final statement against exact ends.

A  every end >= ceil(m/10) in the data file (bases <= 10^6): unit digits (expected: none); for g >= 2 the condition (S):
   Q x^3 = g m A + tau, gcd(Q, A) = 1, tau != 0, 2Q + |tau|/g <= 10, g*rad(g) | tau.  Counts by class (g, Q, tau/g).
B  my own exact J(x), K(x) ([C12] definitions) against the data file on a sample; then, at real long ends, the
   contrapositive of Lemma A inside the actual windows of Lemma B: for every cube position k of the window and every
   lift |t| < 1 whose address lies in the square window, NOT( floor(z'+t) = 0 and 1/b <= z' < 1 - 1/b ).
Usage: t4_data.py DATAFILE [nsample]
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd

def rad(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            r *= p
            while n % p == 0: n //= p
        p += 1
    return r * (n if n > 1 else 1)

def high_stream(num, den, b):
    r = num
    while True:
        r *= b; yield r // den; r %= den

def low_stream(num, den, b):
    inv = pow(den, -1, b); N = num
    while True:
        dg = (N * inv) % b; yield dg; N = (N - dg * den) // b

def J_end(x, m, cap):
    b = m + 1; L = -(-b // 5)
    sq = low_stream(x * x, m * m, b); cu = low_stream(-x**3, m**3, b)
    seen = set(); v = 0
    while v < min(cap, L - 1):
        a, c = next(sq), next(cu)
        if a in seen or c in seen or a == c: break
        seen.add(a); seen.add(c); v += 1
    return v

def K_end(x, m, cap):
    b = m + 1; L = -(-b // 5)
    sq = high_stream(x * x, m * m, b); cu = high_stream(x**3, m**3, b)
    S = [None]; C = [None]            # 1-based digits after the point
    def need(lst, st, n):
        while len(lst) <= n: lst.append(next(st))
    need(S, sq, 6); need(C, cu, 6)
    z2 = 0
    while S[z2 + 1] == 0: z2 += 1; need(S, sq, z2 + 2)
    z3 = 0
    while C[z3 + 1] == 0: z3 += 1; need(C, cu, z3 + 2)
    best = 7; seen = set(); ok = True
    # forced digits for u: squares z2+1..u-3, cubes z3+1..u-4
    u = 7; need(S, sq, u); need(C, cu, u)
    for j in range(z2 + 1, u - 3 + 1):
        if S[j] in seen: ok = False
        seen.add(S[j])
    for j in range(z3 + 1, u - 4 + 1):
        if C[j] in seen: ok = False
        seen.add(C[j])
    if not ok: return 7
    while u + 1 <= min(cap, L - 1):
        u += 1; need(S, sq, u); need(C, cu, u)
        for (lst, j, lo) in ((S, u - 3, z2 + 1), (C, u - 4, z3 + 1)):
            if j >= lo:
                if lst[j] in seen: return max(7, u - 1)
                seen.add(lst[j])
    return max(7, u)

def classify(m, x):
    X = x**3; g = gcd(x * x, m)
    out = []
    for Q in range(1, 5):
        tau = (Q * X) % (g * m)
        if tau > g * m // 2: tau -= g * m
        if tau == 0 or abs(tau) > (10 - 2 * Q) * g: continue
        A = (Q * X - tau) // (g * m)
        if gcd(Q, A) != 1: continue
        assert tau % (g * rad(g)) == 0
        out.append((Q, tau // g))
    return g, out

def lemmaA_insitu(m, x, eps, E):
    """no collision in the windows => for every k in the cube window and every lift with address in the square window,
       the hypothesis of Lemma A fails.  returns (#lifts tested with address in window, #violations)."""
    b = m + 1; X = x**3; q2, s = divmod(x * x, m); g = gcd(x * x, m); M = m // g
    R = pow(s // g, -1, M) if M > 1 else 0
    ks = range(2, E - 5 + 1) if eps == 1 else range(-E, 0)
    lo, hi = (1, E - 4) if eps == 1 else (3, E)
    tested = viol = 0
    for k in ks:
        Nk = X * (k * (k - 1) // 2) * m * m + X * k * m + X
        z = Fr(Nk % m**3, m**3)
        Tk = Fr(Nk, m * m) - eps * Fr(x * x, m)
        zz = z + eps * Fr(s, m); zp = zz - (zz.numerator // zz.denominator)
        t0 = Tk - g * (Tk.numerator // (Tk.denominator * g))
        for t in (t0, t0 - g):
            if not (-1 < t < 1): continue
            jp = int((Tk - t) / g)
            addr = (R * jp) % M
            inwin = any(lo <= a <= hi for a in (addr, addr + M)) if M > 1 else True
            if not inwin: continue
            tested += 1
            if (-zp <= t < 1 - zp) and (Fr(1, b) <= zp < 1 - Fr(1, b)): viol += 1
    return tested, viol

if __name__ == '__main__':
    fn = sys.argv[1]; nsample = int(sys.argv[2]) if len(sys.argv) > 2 else 150
    rng = random.Random(7)
    rows = []
    for line in open(fn):
        p = line.split()
        if len(p) == 5 and p[0] == 'E': rows.append((int(p[1]), int(p[2]), p[3], int(p[4])))
    print('rows', len(rows))
    # ---- A ----
    cls = {}; units = 0; bad = 0; nlong = 0; gset = {}
    for (b, x, end, val) in rows:
        m = b - 1
        if val < -(-m // 10): continue
        nlong += 1
        g, out = classify(m, x)
        gset[g] = gset.get(g, 0) + 1
        if g == 1: units += 1; continue
        if not out:
            bad += 1; print('NOT IN (S):', b, x, end, val, g)
        else:
            key = (g, out[0][0], abs(out[0][1]))
            cls[key] = cls.get(key, 0) + 1
    print('A: ends >= ceil(m/10): %d; unit digits among them: %d; g >= 2 not satisfying (S): %d' % (nlong, units, bad))
    print('A: by g:', sorted(gset.items()))
    print('A: classes (g, Q, |tau|/g): count (least-Q representation):', sorted(cls.items()))
    # ---- B ----
    small = [r for r in rows if r[0] <= 6000 and r[3] >= -(-(r[0] - 1) // 10)]
    samp = rng.sample(small, min(nsample, len(small)))
    okJK = 0; tested = viol = 0
    for (b, x, end, val) in samp:
        m = b - 1
        mine = J_end(x, m, 10**9) if end == 'J' else K_end(x, m, 10**9)
        assert mine == val, (b, x, end, val, mine)
        okJK += 1
        E = -(-m // 10)
        t_, v_ = lemmaA_insitu(m, x, -1 if end == 'J' else 1, E)
        tested += t_; viol += v_
    print('B: my J/K = data on %d sampled long ends (b <= 6000); Lemma A in situ: %d lifts with address in the window, %d violations' % (okJK, tested, viol))
