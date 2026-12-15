#!/usr/bin/env python3
"""Reading B of Theorem M3 (PROOF3.md). Own code, standard library only.
Usage: rb.py PART [args]
  A lo hi        Lemma N(i) for G3 digits vs long division / b-adic inverse, bases lo..hi with 3 || m
  B lo hi        P_tau, S_tau exact; G3W wall table (both directions); E'_tau collisions; T3 identity; Q3 quadruples
  C lo hi step   longest cube-distinct run in a window vs each applicable lemma bound (W3, T3, Q3)
  E lo hi        enumerate E3 for lo <= M < hi, classify
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, isqrt, ceil

def g3(m):
    M = m // 3
    out = []
    for r in range(1, M):
        v = (3 * r ** 3) % M
        if v == 1 % M:
            t = 1
        elif v == (M - 1) % M:
            t = -1
        else:
            continue
        x = 3 * r
        X = x ** 3
        P, tau = divmod(X - 9 * t, m)  # X = P m + 9t
        assert tau == 0
        out.append((x, t, P))
    return out

def Dk(X, m, k):
    m3 = m ** 3
    r = (X * (k * (k - 1) // 2 * m * m + k * m + 1)) % m3
    return ((m + 1) * r) // m3

def psi(X, m, k):
    m3 = m ** 3
    r = (X * (k * (k - 1) // 2 * m * m + k * m + 1)) % m3
    v = Fr((m + 1) * r, m3)
    return v - (v.numerator // v.denominator)

def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def bases(lo, hi):
    for b in range(lo, hi + 1):
        m = b - 1
        if m % 3 == 0 and m % 9 != 0:
            yield b

# ---------------- part A
def partA(lo, hi):
    nb = nd = 0
    for b in bases(lo, hi):
        m = b - 1
        m3 = m ** 3
        for (x, t, P) in g3(m):
            X = x ** 3
            K = 25
            # high: digits after the point of X/m^3 by long division
            rem = X
            for j in range(1, K + 1):
                rem *= b
                dig, rem = divmod(rem, m3)
                assert dig == Dk(X, m, j - 1), ("hi", b, x, j)
            # low: b-adic -X/m^3 mod b^K
            mod = b ** K
            N = (-X * pow(m3, -1, mod)) % mod
            for j in range(K):
                dig = (N // b ** j) % b
                assert dig == Dk(X, m, -j - 1), ("lo", b, x, j)
            nd += 1
        nb += 1
    print(f"A: bases {lo}..{hi} with 3||m: {nb}, digits {nd}, 25 high + 25 low digits each: all equal D(k)")

# ---------------- part B
def walls_G3(M, t, P, d):
    """Return list of (S class rep, modulus sigma, e0 function, s) per G3W."""
    Pp = P // 3
    f = 0
    Mp = M
    while Mp % 2 == 0:
        Mp //= 2
        f += 1
    return f, Mp, Pp

def partB(lo, hi):
    rnd = random.Random(12345)
    nP = nS = nW = nWc = nE = nT = nQ = 0
    for b in bases(lo, hi):
        m = b - 1
        M = m // 3
        D3 = g3(m)
        f = 0
        Mp = M
        while Mp % 2 == 0:
            Mp //= 2; f += 1
        fac = factor(M)
        for (x, t, P) in D3:
            X = x ** 3
            tau = 9 * t
            Pp = P // 3
            Xt = lambda S: tau * (S - 1) + 2 * P
            # P_tau: random pairs satisfying hypotheses
            for _ in range(30):
                S = rnd.randrange(-3 * m, 3 * m)
                # find e with e = S mod 2, 2m | e Xt(S)
                xt = Xt(S)
                g = (2 * m) // gcd(2 * m, xt) if xt != 0 else 1
                e = g
                if (e - S) % 2:
                    if e % 2 == 0:
                        continue
                    e *= 2
                if e > 3 * m:
                    continue
                k1, k2 = (S + e) // 2, (S - e) // 2
                F1 = Fr(X * (k1 * (k1 - 1) // 2 * m * m + k1 * m + 1), m ** 3)
                F2 = Fr(X * (k2 * (k2 - 1) // 2 * m * m + k2 * m + 1), m ** 3)
                diff = F1 - F2 - Fr(tau * e, m * m)
                assert diff.denominator == 1, ("Ptau", b, x, S, e)
                lam = Fr(abs(tau) * e * b, m * m)
                if lam < 1:
                    p2 = psi(X, m, k2)
                    bad = (p2 >= 1 - lam) if tau > 0 else (p2 < lam)
                    if not bad:
                        assert Dk(X, m, k1) == Dk(X, m, k2), ("Ptau digit", b, x, S, e)
                nP += 1
            # S_tau identity
            for _ in range(10):
                S = rnd.randrange(-3 * m, 3 * m)
                e = rnd.randrange(1, 2 * m)
                if (e - S) % 2:
                    e += 1
                ep = rnd.randrange(1, 2 * m)
                if (ep - S) % 2:
                    ep += 1
                lhs = psi(X, m, (S - e) // 2) - psi(X, m, (S - ep) // 2)
                rhs = Fr(tau * ((e * e - 4 * e) - (ep * ep - 4 * ep)), 8 * m) - Fr((e - ep) * Xt(S), 4 * m) \
                    - Fr(tau * (e - ep), 2 * m * m)
                assert (lhs - rhs).denominator == 1, ("Stau", b, x)
                # psi formula itself
                k = rnd.randrange(-3 * m, 3 * m)
                fo = Fr(tau * (k + 1) * k // 2 + P * (k + 1), m) + Fr(P + tau * (k + 1), m * m) + Fr(tau, m ** 3)
                assert (psi(X, m, k) - fo).denominator == 1
                nS += 1
            # G3W both directions, over one full period of S, for d in odd divisors of M' (incl 1)
            divs = [1]
            for p, a in fac.items():
                if p == 2:
                    continue
                divs = [dd * p ** i for dd in divs for i in range(a + 1)]
            for d in divs:
                if f == 0:
                    sig = M // d
                    s = 4 * d
                    cls = [S for S in range(0, 2 * sig) if (3 * t * (S - 1) + 2 * Pp) % (M // d) == 0]
                    # proof says: one class mod sigma
                    assert len(cls) == 2, ("G3W a count", b, x, d, len(cls))
                    for S in cls:
                        e0 = d if S % 2 else 2 * d
                        assert (e0 * Xt(S)) % (2 * m) == 0 and (s * Xt(S)) % (4 * m) == 0 and e0 <= s
                        nW += 1
                else:
                    sig = 2 * Mp // d
                    e0 = 2 ** (f + 1) * d
                    s = 2 ** (f + 2) * d
                    cls = [S for S in range(0, sig) if S % 2 == 0 and (3 * t * (S - 1) + 2 * Pp) % (Mp // d) == 0]
                    assert len(cls) == 1, ("G3W b count", b, x, d, len(cls))
                    S = cls[0]
                    assert (e0 * Xt(S)) % (2 * m) == 0 and (s * Xt(S)) % (4 * m) == 0
                    nW += 1
                # E'_tau: where 9 s'^2 <= 4M, test actual collisions at every wall in [-2M, 2M] of the class
                sp = s * ceil(16 / s)
                if 9 * sp * sp <= 4 * M and m >= 50:
                    if f == 0:
                        rep = [S for S in range(0, sig) if (3 * t * (S - 1) + 2 * Pp) % (M // d) == 0]
                    else:
                        rep = cls
                    for S0 in rep:
                        for S in range(S0 - sig * (2 * M // sig + 1), 2 * M, sig):
                            if f == 0:
                                e0 = d if S % 2 else 2 * d
                            E = e0 + sp
                            ok = Dk(X, m, (S + e0) // 2) == Dk(X, m, (S - e0) // 2) or \
                                 Dk(X, m, (S + E) // 2) == Dk(X, m, (S - E) // 2)
                            assert ok, ("E'tau", b, x, d, S)
                            # Theta vs lambda(E) exact
                            G = sp * (2 * e0 + sp - 4)
                            Th = Fr(tau * G, 8 * m) - Fr(tau * sp, 2 * m * m)
                            assert abs(Th) < Fr(1, 2) and abs(Th) >= Fr(abs(tau) * E * b, m * m)
                            nE += 1
            # T3 second-difference identity and wall property on chains
            for D, a in fac.items():
                if D == 2 or a != 1:
                    continue
                H = M // D
                if f == 0:
                    S0 = next(S for S in range(0, H) if (3 * t * (S - 1) + 2 * Pp) % H == 0)
                else:
                    S0 = next(S for S in range(1, 2 * H, 2) if (3 * t * (S - 1) + 2 * Pp) % (2 * H) == 0)
                e0 = D if S0 % 2 else 2 * D
                ys = []
                for i in range(6):
                    S = S0 + 2 * i * H - 6 * H
                    assert (e0 * Xt(S)) % (2 * m) == 0 and (e0 - S) % 2 == 0
                    ys.append(psi(X, m, (S - e0) // 2))
                for i in range(4):
                    sd = ys[i + 2] - 2 * ys[i + 1] + ys[i]
                    assert (sd - Fr(3 * t * H, D)).denominator == 1
                    nT += 1
            # Q3 quadruples: primes D >= 5 with D^2 | M (test lemma mechanics also for small D, D != 3)
            for D, a in fac.items():
                if D == 2 or a < 2:
                    continue
                i0 = next(i for i in range(D) if (3 * t * (2 * i - 1) + 2 * Pp) % D == 0)
                step = 2 * M // D
                for j0 in range(-3, 3):
                    ks = [i0 + (j0 + j) * step for j in range(4)]
                    q0 = 3 * t * (i0 * (i0 - 1) // 2) + Pp * i0
                    for k in ks:
                        qk = 3 * t * (k * (k - 1) // 2) + Pp * k
                        assert (qk - q0) % M == 0
                    vals = {Dk(X, m, k) for k in ks}
                    if D >= 37:
                        assert len(vals) <= 3
                    nQ += 1
    print(f"B: bases {lo}..{hi}: P_tau pairs {nP}, S_tau/psi {nS}, G3W walls {nW}, E'_tau walls {nE} "
          f"(collision + Theta checks), T3 second differences {nT}, Q3 quadruples {nQ}: all pass")

# ---------------- items
def items(M):
    """Return dict of applicable lemma run bounds (lemma hypotheses only) and theorem items."""
    m = 3 * M
    fac = factor(M)
    f = fac.get(2, 0)
    Mp = M >> f
    res = {}
    # W3
    cands = [d for d in fac if d != 2]
    if f >= 2:
        cands.append(1)
    for d in cands:
        s = 2 ** (f + 2) * d
        sp = s * ceil(16 / s)
        if 9 * sp * sp <= 4 * M:
            R = Fr(M, 2 * d) + 2 * d + sp if f == 0 else Fr(M, 2 ** f * d) + 2 ** (f + 1) * d + sp
            res.setdefault('W3', []).append((d, R, 2 * R + 6 < Fr(3 * M + 1, 5)))
    # T3
    c29 = ceil(Fr(29 * M, 100))
    for D, a in fac.items():
        if D == 2 or a != 1:
            continue
        H = M // D
        w = Fr(18 * D * (m + 1), m * m)
        if not 4 * w < 1:
            continue
        N = (c29 - 1 - 2 * D) // H
        n = (N - 1) // 2
        if n >= 1 and Fr(n * n, D) >= 2 * w:
            res.setdefault('T3', []).append((D, c29 - 1, Fr(58 * M, 100) + 6 < Fr(3 * M + 1, 5)))
    # Q3
    for D, a in fac.items():
        if D >= 37 and a >= 2:
            res.setdefault('Q3', []).append((D, Fr(8 * M, D), 2 * (Fr(8 * M, D) + 1) + 6 < Fr(3 * M + 1, 5)))
    return res

def longest_distinct(seq):
    last = {}
    best = start = 0
    for i, v in enumerate(seq):
        if v in last and last[v] >= start:
            start = last[v] + 1
        last[v] = i
        best = max(best, i - start + 1)
    return best

def partC(lo, hi, step):
    nb = nd = 0
    worst = {}
    rnd = random.Random(7)
    for b in range(lo, hi + 1, step):
        if (b - 1) % 3 or (b - 1) % 9 == 0:
            continue
        m = b - 1
        M = m // 3
        it = items(M)
        if not it:
            continue
        nb += 1
        for (x, t, P) in g3(m):
            X = x ** 3
            # window: low end k in [-3M, -1], high end [0, 3M], plus a random far window
            best = 0
            for (a0, a1) in [(-3 * M, 3 * M), ]:
                best = max(best, longest_distinct([Dk(X, m, k) for k in range(a0, a1)]))
            off = rnd.randrange(m * m)
            best = max(best, longest_distinct([Dk(X, m, k) for k in range(off, off + 3 * M)]))
            nd += 1
            for name, lst in it.items():
                for entry in lst:
                    if name == 'W3':
                        bound = entry[1]
                        ok = best <= bound
                    elif name == 'T3':
                        bound = entry[1]
                        ok = best <= bound
                    else:
                        bound = entry[1]
                        ok = best < bound
                    assert ok, (b, x, name, entry, best)
                    r = Fr(best) / bound
                    if name not in worst or r > worst[name][0]:
                        worst[name] = (r, b, x, entry[0], best, float(bound))
    print(f"C: bases {lo}..{hi} step {step} with some lemma applicable: {nb}, digits {nd}; all runs within bounds")
    for k, v in worst.items():
        print(f"   tightest {k}: run/bound = {float(v[0]):.3f} at b={v[1]} x={v[2]} param={v[3]} run={v[4]} bound={v[5]:.1f}")

def partE(lo, hi):
    cnt = 0
    kinds = {'P': 0, '2P': 0, 'other': 0}
    others = []
    for M in range(lo, hi):
        if M % 3 == 0:
            continue
        it = items(M)
        killed = any(e[2] for lst in it.values() for e in lst)
        if killed:
            continue
        cnt += 1
        fac = factor(M)
        if len(fac) == 1 and list(fac.values()) == [1]:
            kinds['P'] += 1
        elif fac.get(2) == 1 and len(fac) == 2 and all(v == 1 for v in fac.values()):
            kinds['2P'] += 1
        else:
            kinds['other'] += 1
            others.append((M, fac))
    print(f"E: {lo} <= M < {hi}, 3 !| M: |E3| = {cnt}; {kinds}")
    for M, fac in others:
        print("   ", M, "*".join(f"{p}^{a}" if a > 1 else str(p) for p, a in sorted(fac.items())))

if __name__ == '__main__':
    part = sys.argv[1]
    args = list(map(int, sys.argv[2:]))
    {'A': partA, 'B': partB, 'C': partC, 'E': partE}[part](*args)
