#!/usr/bin/env python3
"""check2 (independent checker of XII-10): every threshold and computed bound, recomputed from the formulas of
PROOF.md / XII-9 PROOF.md, without importing the author's libraries.  python3 -I nums.py"""
from math import sin, cos, pi, sqrt, ceil, floor, gcd
from fractions import Fraction

ALPHA = 0.0885
B = 20

def sinc(u):
    return 1.0 if u == 0 else sin(pi * u) / (pi * u)

def kappa(z):
    return 1.0 if z == 0 else (pi * z / sin(pi * z)) ** 2

def Fh(t):
    t = abs(t)
    return (2 - t + sin(pi * t) / pi) / 4 if t <= 2 else 0.0

def wbar(j, b0):
    return 2 * Fh(j / 9) + 17 / (9 * b0)

def lowest(j):
    g = gcd(j, 9); return j // g, 9 // g

# ---------------- 1. XII-9 Computation T at M0 (only S1 for 3 !| x and S9 for 3 | x) ----------------
def Ebar(m, d):
    t = (ALPHA * m - 6) / 2; b = m + 1
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi ** 2 / (4 * b ** 3)

def S1(q0, tau, M0):
    b0 = 9 * M0 + 1; t0 = (9 * ALPHA * M0 - 6) / 2; s = 0.0
    for j in range(1, 18):
        p, r = lowest(j); w = wbar(j, b0)
        if p % q0 == 0:
            i = p // q0
            core = min(1.0, (sinc(0.5 * ALPHA * i * tau / r) ** 2 + 3 * pi * i * abs(tau) / (9 * M0 * r))
                       * kappa(i * abs(tau) / (9 * M0 * r)))
            s += w * r ** -0.5 * (core + (r - 1) * r * r / t0 ** 2)
        else:
            s += w * r ** -0.5 * (1 / (4 * B * B) + (r - 1) * r * r / t0 ** 2)
    return s

def S9(q0, t, M0):
    b0 = 9 * M0 + 1; s = 0.0
    for j in range(1, 18):
        w = wbar(j, b0)
        if j % q0 == 0:
            i = j // q0
            s += w * min(1.0, (sinc(1.5 * ALPHA * i * t) ** 2 + pi * i * abs(t) / M0) * kappa(i * abs(t) / (3 * M0)))
        else:
            s += w / (4 * B * B)
    return s

def lists(M0):
    th9 = 0.5 - Ebar(9 * M0, 9); th1 = 0.5 - Ebar(9 * M0, 1)
    l9 = []
    for q0 in range(1, 18):
        for t in range(1, 151):
            if gcd(q0, t) not in (1, 3, 9) and any(gcd(q0, t) % pp == 0 for pp in (2, 5, 7, 11, 13, 17)):
                continue
            # Lemma 5 constraints: no prime other than 3 divides gcd; 3|q0 => 3|t; 9|q0 => 9 !| t
            g = gcd(q0, t)
            while g % 3 == 0: g //= 3
            if g != 1: continue
            if q0 % 3 == 0 and t % 3: continue
            if q0 % 9 == 0 and t % 9 == 0: continue
            v = S9(q0, t, M0)
            if v >= th9: l9.append((q0, t, v))
    l1 = []
    for q0 in (1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17):
        for tau in range(1, 4068):
            if gcd(q0, tau) != 1: continue
            if tau % 9 not in (q0 % 9, (-q0) % 9): continue
            v = S1(q0, tau, M0)
            if v >= th1: l1.append((q0, tau, v))
    return th9, th1, l9, l1

# ---------------- 2. Theorem A ----------------
CLASSES_A = {(2, 3): (40, 60), (4, 1): (200, 80), (4, 3): (30, 20), (6, 3): (20, 15), (8, 1): (30, 12)}

def ellA(q0, t, M):
    ginf = (9 - 2.3895 * t) / q0
    eg = 3 * t * (6 + 2 * q0) / (q0 * M)
    return (1 - (ginf + eg) / 2) / 2, ginf, 2.3895 * t / q0 - eg

def epsS(ell, R, Nfun, MA):
    corr = (1 - (pi * (R + 1) / MA) ** 2 / 6) ** -2
    tot = 0.0
    for r in range(1, R + 1):
        f3 = (sinc(r * ell / 2) ** 2 + 4 * pi * r / MA) * corr
        N = Nfun(r)
        if N == 'M/5':
            T2s = (0.39825 - 2 / MA) * MA * sin(pi / 5)  # |nu| >= M/5 -> sin >= sin(pi/5) (author uses pi/8)
        else:
            T2s = (0.39825 - 2 / MA) * pi * N * (1 - (pi * N / MA) ** 2 / 6)
        tot += 2 * f3 * min(1.0, 1 / T2s ** 2)
    last = (0.60175 + 2 / MA) / ((0.39825 - 2 / MA) * (ell / 2 - 4 / MA) ** 2 * pi ** 2 * (R + 1) ** 2) * corr
    return tot + last

def starA(q0, t, M, R, Nfun, special=False):
    ell, ginf, Dlow = ellA(q0, t, M)
    if not (0 < ell <= 0.5 and ell <= Dlow): return False, None
    e = epsS(ell, R, Nfun, M)
    lhs = (ell / (6 * t) - 1 / M) * (0.39825 - 2 / M) * (ell / 2 - 4 / M) * (1 - e)
    rhs = (1 + 8 / sqrt(M)) / sqrt(M)
    return lhs > rhs, (ell, e, lhs / rhs)

def least(pred, lo, hi):
    assert pred(hi) and not pred(lo)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if pred(mid): hi = mid
        else: lo = mid
    return hi

# ---------------- 3. Theorem B ----------------
NV = [1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46]

def h(w):
    if abs(abs(w) - 1) < 1e-12: return 0.5
    return abs(sinc(w) / (1 - w * w))

def h2(w):
    a = abs(w)
    if abs(a - 1) < 1e-9: return abs(sinc(w) / (1 - w * w / 4)) * 0 + 2 / 3 * 1.0  # limit computed below
    if abs(a - 2) < 1e-9: return 1 / 3 * 1.0
    return abs(sinc(w) / ((1 - w * w) * (1 - w * w / 4)))

def h2lim(w):
    a = abs(w)
    if abs(a - 1) < 1e-9 or abs(a - 2) < 1e-9:
        e = 1e-6
        return max(h2(a + e), h2(a - e)) + 1e-6
    return h2(w)

def env(u): return 8.005 / (pi * u * (u * u - 4.000001))

def tau_j(j, R0=12, upto=200000):
    s = sum(env(r - j / 9) + env(r + j / 9 - 1e-6) for r in range(R0 + 1, upto))
    # tail beyond upto: env(u) ~ 8.005/(pi u^3); sum_{r>=U} 2*8.005/(pi (r-2)^3) <= 8.005/(pi (U-3)^2)
    return s + 8.005 / (pi * (upto - 3) ** 2) + 1e-8

def tau2(R0=12, upto=200000):
    s = 2 * sum(128.01 / (pi * (r - 4.000001) ** 5) for r in range(R0 + 1, upto))
    return s + 1e-8 + 1e-12

def certB(q0, tau, M0, N=NV, verbose=False):
    m0 = 9 * M0; b0 = m0 + 1
    mu0 = 1 / (0.0885 - 6 / m0)
    t0 = (0.0885 * m0 - 6) / 2
    ETA = 2e-5
    def errj(j):
        s = 0.0
        if j:
            s += (h(j / 18) + ETA) / (t0 * sin(pi / 9))
        for r in range(1, 13):
            for rr in (r, -r):
                s += (h((rr - j / 9) / 2) + ETA) * min(1.0, mu0 / N[r - 1])
        return s + tau_j(j)
    e0 = errj(0)
    e2 = sum(2 * (h2lim(r / 2) + ETA) * min(1.0, mu0 / N[r - 1]) for r in range(1, 13)) + tau2()
    Xi = (1 + e2) / ((1 - e0) ** 2 * sqrt(1 - 1 / m0 ** 2))
    res = 0.0
    for j in range(1, 18):
        p, r = lowest(j); w = wbar(j, b0)
        if p % q0 == 0:
            i = p // q0
            U = r ** -0.5 * (min(1.0, (sinc(0.04425 * i * tau / r) ** 2 + 3 * pi * i * tau / (m0 * r))
                                 * kappa(i * tau / (m0 * r))) + (r - 1) * r * r / t0 ** 2)
        else:
            rho = 1 / q0 - p * tau / (q0 * m0)
            U = r ** -0.5 * ((r / (2 * t0 * rho)) ** 2 + (r - 1) * r * r / t0 ** 2)
        if j % 9:
            PQ = (errj(j) / (1 - e0)) ** 2
            if p % q0 != 0: PQ = min(PQ, 1.0)
        else:
            PQ = 1.0
        res += w * PQ * U
    t = t0
    nonres = sqrt(m0) / t * (3 * b0 * Xi / t - 0.5) + 3 * pi ** 2 / (4 * b0 ** 3)
    return e0, e2, Xi, res, nonres, res + nonres

# ---------------- 4. Theorem D ----------------
def boundD(M):
    m = 9 * M; b = m + 1
    cG = 9 / (4 / 45 - 8.8 / m)
    E = 24 * sqrt(m) * (m + 1) / ((4 * m / 45 - 7.8) * m)
    gen = (8.5 + 36 / b) * (cG / 486) ** 2 + E + 3 * pi ** 2 / (4 * b ** 3)
    # family: sup over [lo*i, 0.75 i] of sinc^2, grid + Lipschitz pi
    lo = 5 * (0.4 * M - 3.9) / (3 * M)
    res = 0.0
    for i in range(1, 9):
        a, c = lo * i, 0.75 * i
        n = 20000; best = 0.0
        for k in range(n + 1):
            u = a + (c - a) * k / n
            best = max(best, sinc(u) ** 2)
        best += pi * (c - a) / n
        res += wbar(2 * i, b) * best * kappa(40 / (3 * M))
    Tlow = 0.4 * M - 3.9
    for j in range(1, 18, 2):
        z = 0.5 - 5 * j / (6 * M)
        res += wbar(j, b) * 1 / (Tlow * sin(pi * z)) ** 2
    fam = res + E + 3 * pi ** 2 / (4 * b ** 3)
    # integrality sum
    big = 0
    for qa, qc in ((4, 4), (4, 2), (2, 4)):
        big = max(big, 27 * 17 ** 3 * qa + qc * (17 * qa + 34) ** 3)
    return gen, cG, E, res, fam, big

if __name__ == '__main__':
    print('== 1. lists at M0 = 1,777,778 (own code) ==')
    for M0 in (10 ** 6, 1777778):
        th9, th1, l9, l1 = lists(M0)
        print('M0 =', M0, 'thresholds', round(th9, 6), round(th1, 6))
        print('  3|x listed:', [(q, t, round(v, 4)) for q, t, v in l9])
        ev = sorted((q, t) for q, t, v in l1 if q % 2 == 0)
        print('  3!|x listed (%d):' % len(l1), 'even:', ev)
        print('  odd 3!|x max 900 q tau:', max(900 * q * t for q, t, v in l1 if q % 2), 'q0 values', sorted(set(q for q, t, v in l1)))
        near = sorted(((q, t, v) for q0 in (2, 4, 8) for q, t, v in
                       [(q0, tt, S1(q0, tt, M0)) for tt in range(1, 120) if gcd(q0, tt) == 1 and tt % 9 in (q0 % 9, (-q0) % 9)]),
                      key=lambda z: -z[2])
        print('  even 3!|x S1 values near threshold:', [(q, t, round(v, 5)) for q, t, v in near if abs(v - th1) < 0.1])
    print('== 2. Theorem A ==')
    for (q0, t), (R, N) in CLASSES_A.items():
        Nf = lambda r, N=N: N
        MI = q0 * q0 * (N - 1) ** 3 + R ** 3 * t * t + 1
        pred = lambda M: starA(q0, t, M, R, Nf)[0]
        MR = least(pred, 1000, 10 ** 9)
        ok, info = starA(q0, t, MR, R, Nf)
        print((q0, t), 'M_I =', MI, 'M_R =', MR, 'M_A =', max(MI, MR), 'ell=%.7f eps=%.5f' % (info[0], info[1]))
        # monotonicity spot check above
        bad = [M for M in (MR + 1, MR + 10, 2 * MR, 10 * MR, 10 ** 9) if not pred(M)]
        print('   fails above at', bad)
    Nf = lambda r: (r // 4) if r % 4 == 0 else 'M/5'
    pred = lambda M: starA(8, 1, M, 40, Nf)[0]
    MR = least(pred, 1000, 10 ** 8)
    print('(8;1) special M_R =', MR, starA(8, 1, MR, 40, Nf)[1])
    print('== 3. Theorem B at M0 = 1,777,778 ==')
    mx = 0
    for q0, taus in ((2, (7, 11, 25, 29, 43, 47, 61, 65)), (4, (5, 13, 23, 31, 41, 49, 59, 67))):
        for tau in taus:
            e0, e2, Xi, res, nr, tot = certB(q0, tau, 1777778)
            mx = max(mx, tot)
            print((q0, tau), 'err0=%.5f err2=%.5f Xi=%.5f res=%.5f nonres=%.5f total=%.5f' % (e0, e2, Xi, res, nr, tot))
    print('largest', mx)
    for M0 in (1777778, 1800000, 2000000, 5000000, 10 ** 7, 10 ** 8, 10 ** 10):
        print('  M0', M0, max(certB(q, t, M0)[5] for q, ts in ((2, (7, 11)), (4, (5, 13))) for t in ts))
    print('== 4. Theorem D ==')
    for M in (4775437, 5 * 10 ** 6, 10 ** 7, 10 ** 8, 10 ** 10):
        print(M, ['%.5f' % v if isinstance(v, float) else v for v in boundD(M)])
