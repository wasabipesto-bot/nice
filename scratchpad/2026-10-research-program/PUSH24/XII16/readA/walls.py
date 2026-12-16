#!/usr/bin/env python3
"""Reading A, XII-16: own exact tests of Lemma 1, Lemma 3 (+parity), Prop 4, Cor 5 (a)-(e), Prop 6 on real cube digits.
Usage: walls.py m_lo m_hi [extra m ...]   (exact integer/Fraction arithmetic only)"""
import sys
from fractions import Fraction as Fr
from math import gcd

def divisors(n):
    ds = [1]
    p = 2; t = n
    while p * p <= t:
        if t % p == 0:
            e = 0
            while t % p == 0:
                t //= p; e += 1
            ds = [d * p**i for d in ds for i in range(e + 1)]
        p += 1
    if t > 1:
        ds = [d * q for d in ds for q in (1, t)]
    return sorted(ds)

def zrow(m, x, W):
    b = m + 1; X = x**3; M3 = m**3
    R = {}
    for k in range(-W, W + 1):
        R[k] = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % M3
    Z = {k: (b * r) // M3 for k, r in R.items()}
    return R, Z

def dist(y):  # distance to nearest integer, exact
    f = y - (y.numerator // y.denominator)
    return min(f, 1 - f)

def centred(a, n):
    a %= n
    if 2 * a > n:
        a -= n
    return a

stats = {}
SLOW = False
def bump(k, v=1):
    stats[k] = stats.get(k, 0) + v
fails = []

def run_m(m):
    b = m + 1; M3 = m**3
    W = 2 * m + 40
    divs = divisors(m)
    for x in range(1, m):
        X = x**3
        if SLOW and all(2 * (4 * abs(centred(q * X, m)) + 2) ** 2 > m for q in (1, 2, 3)):
            continue
        R, Z = zrow(m, x, W)
        # sanity: high cube digit j of (x/m)^3 is Z(j-1) (direct long division), j = 1..4
        num = X % M3
        for j in range(1, 5):
            num *= b
            dj = num // M3; num %= M3
            if dj != Z[j - 1]:
                fails.append(('digit-sanity', m, x, j)); break
        for q in (1, 2, 3):
            t0 = centred(q * X, m)
            taus = {t for t in (t0, t0 + m, t0 - m) if t != 0}
            if SLOW:
                taus = {t for t in taus if 2 * (4 * abs(t) + 2) ** 2 <= m}
            for tau in taus:
                zeta = (q * X - tau) // m
                assert q * X == m * zeta + tau
                sg = 1 if tau > 0 else -1
                for D in divs:
                    N = m // D
                    if SLOW and N < 2 * (4 * abs(tau) + 2) ** 2: continue
                    eps = Fr(D * abs(tau) * b, m * m)
                    qD = q * D
                    # walls in a range so that positions up to 10*qD*... stay inside [-W, W]
                    smax = 2 * m
                    walls = []
                    for s in range(-smax, smax + 1):
                        E = tau * (s - 1) + 2 * zeta
                        if s % 2 == 0 and E % N == 0:
                            walls.append((s, 'I', E // N))
                        elif s % 2 == 1 and qD % 2 == 1 and E % (2 * N) == 0:
                            walls.append((s, 'H', E // N))
                    for (s, ty, t) in walls:
                        par = 0 if ty == 'I' else 1
                        jl = [j for j in range(1, 13) if j % 2 == par]
                        def inside(j):
                            return abs(s) + j * qD <= 2 * W
                        def coll(j):
                            return Z[(s - j * qD) // 2] == Z[(s + j * qD) // 2]
                        # Lemma 1
                        for j in ([] if SLOW else jl[:3]):
                            if not inside(j): continue
                            kp, km = (s + j * qD) // 2, (s - j * qD) // 2
                            lhs = Fr(R[kp] - R[km], M3) - Fr(j * D * tau, m * m)
                            bump('L1')
                            if lhs.denominator != 1:
                                fails.append(('L1', m, x, q, tau, D, s, j))
                        # Lemma 3 + Prop 4 for pairs (j1,j2)
                        for i1 in range(0 if not SLOW else len(jl)):
                            for i2 in range(i1 + 1, len(jl)):
                                j1, j2 = jl[i1], jl[i2]
                                if not inside(j2) or (SLOW and j2 > 6): continue
                                n = (j2 - j1) // 2; p = (j1 + j2) // 2
                                k1 = (s - j1 * qD) // 2; k2 = (s - j2 * qD) // 2
                                w = s - 1 - p * qD
                                Hh = b * n * (zeta * D * w + t) - n * p * tau * q * D * D
                                Om = Fr(n * p * tau * q * D, 2 * N)
                                u1 = Fr(b * R[k1], M3); u2 = Fr(b * R[k2], M3)
                                diff = u1 - u2 - (Fr(Hh, 2) - Om + n * sg * eps)
                                bump('L3')
                                if diff.denominator != 1:
                                    fails.append(('L3', m, x, q, tau, D, s, j1, j2))
                                if (ty == 'I' and n % 2 == 0) or (ty == 'H' and p % 2 == 0):
                                    bump('L3par')
                                    if Hh % 2: fails.append(('L3par', m, x, q, tau, D, s, j1, j2))
                                if j2 * eps < 1 and dist(Om - Fr(Hh, 2)) >= p * eps:
                                    bump('P4applies')
                                    if not (coll(j1) or coll(j2)):
                                        fails.append(('P4', m, x, q, tau, D, s, j1, j2))
                        # Corollary 5
                        at = abs(tau)
                        if ty == 'I':
                            c = s // 2
                            if inside(4) and qD >= 3 and 3 * D * at * (qD + 2 + Fr(2, m)) <= m:
                                bump('C5a')
                                if not (coll(2) or coll(4)): fails.append(('C5a', m, x, q, tau, D, s))
                            if inside(6) and qD >= 2 and D * at * (4 * qD + 4 + Fr(4, m)) <= m:
                                bump('C5b')
                                if not (coll(2) or coll(6)): fails.append(('C5b', m, x, q, tau, D, s))
                            if inside(10) and D * at * (12 * qD + 6 + Fr(6, m)) <= m:
                                bump('C5c')
                                if not (coll(2) or coll(10)): fails.append(('C5c', m, x, q, tau, D, s))
                            # data form at qD = 2 (claimed false): pairs (2,4)
                            if inside(4) and qD == 2 and 6 * at * q * D * D <= m:
                                bump('dataform_qD2')
                                if not (coll(2) or coll(4)):
                                    bump('dataform_qD2_fail'); print('dataform fail b,x,q,tau,D,c', b, x, q, tau, D, s // 2, flush=True)
                        else:
                            if inside(3) and qD >= 3 and D * at * (qD + 2 + Fr(2, m)) <= m:
                                bump('C5d')
                                if not (coll(1) or coll(3)): fails.append(('C5d', m, x, q, tau, D, s))
                            if inside(7) and D * at * (6 * qD + 4 + Fr(4, m)) <= m:
                                bump('C5e')
                                if not (coll(1) or coll(7)): fails.append(('C5e', m, x, q, tau, D, s))
                        # Proposition 6
                        Nmin = 2 * (4 * at + 2) ** 2
                        if N >= Nmin:
                            if ty == 'I':
                                om = centred(4 * tau * qD, N); a = Fr(4 * at * b, m)
                                if abs(om) >= a or om == 0: r = 1
                                else: r = (a / abs(om)).__floor__() + 1
                                assert r <= 4 * at + 1
                                if om != 0:
                                    if inside(6 * r):
                                        bump('P6I' if r == 1 else 'P6I_r>1')
                                        if not (coll(2 * r) or coll(6 * r)):
                                            fails.append(('P6I', m, x, q, tau, D, s, r))
                                else:
                                    c = s // 2
                                    if abs(c) + 3 * qD <= W:
                                        bump('P6I_transl')
                                        z = [Z[c - qD], Z[c + qD], Z[c + 3 * qD]]
                                        if not (z[0] == z[1] or z[1] == z[2]):
                                            fails.append(('P6I0', m, x, q, tau, D, s))
                            else:
                                om = centred(tau * qD, N); a = Fr(2 * at * b, m)
                                if abs(om) >= a or om == 0: r = 1
                                else:
                                    f = (a / abs(om)).__floor__()
                                    r = f + 1 if (f + 1) % 2 == 1 else f + 2
                                assert r <= 2 * at + 1 and r % 2 == 1
                                if om != 0:
                                    if inside(3 * r):
                                        bump('P6H' if r == 1 else 'P6H_r>1')
                                        if not (coll(r) or coll(3 * r)):
                                            fails.append(('P6H', m, x, q, tau, D, s, r))
                                else:
                                    if abs(s) + 3 * qD <= 2 * W:
                                        bump('P6H_transl')
                                        z = [Z[(s - qD) // 2], Z[(s + qD) // 2], Z[(s + 3 * qD) // 2]]
                                        if not (z[0] == z[1] or z[1] == z[2]):
                                            fails.append(('P6H0', m, x, q, tau, D, s))

if __name__ == '__main__':
    SLOW = sys.argv[1] == 'slow'
    if SLOW: sys.argv.pop(1)
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    ms = list(range(lo, hi + 1)) + [int(a) for a in sys.argv[3:]]
    for m in ms:
        run_m(m)
    print('m range', lo, hi, 'extra', sys.argv[3:])
    for k in sorted(stats): print(k, stats[k])
    print('FAILS', len(fails))
    for f in fails[:40]: print(f)
