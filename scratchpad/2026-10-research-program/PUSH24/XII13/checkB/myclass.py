# Referee B: independent re-implementation of Computation T (Prop. A lists) and of (*1) for Theorem A1.
# Written from the text of PROOF-v1.md §3, §6 only (lib13.py not read).
from math import pi, sin, sqrt, ceil, floor, gcd
import sys

AL = 0.07
B = 20.0

def F(t):
    t = abs(t)
    if t >= 2: return 0.0
    return (2 - t + sin(pi * t) / pi) / 4

def sinc2(u):
    if u == 0: return 1.0
    return (sin(pi * u) / (pi * u)) ** 2

def kap(z):
    if z == 0: return 1.0
    return (pi * z / sin(pi * z)) ** 2

def wbar(j, b0):
    return 2 * F(j / 3) + 5 / (3 * b0)

def Ebar(m, d, al=AL):
    b = m + 1
    t = (al * m - 6) / 2
    return (sqrt(m / d) / t) * (2 * b / t - 0.5) + 3 * pi ** 2 / (4 * b ** 3)

def S3(q0, t, M0, al=AL):
    b0 = 3 * M0 + 1
    s = 0.0
    for j in range(1, 6):
        if j % q0 == 0:
            i = j // q0
            v = (sinc2(1.5 * al * i * t) + 3 * pi * i * abs(t) / M0) * kap(i * abs(t) / M0)
            s += wbar(j, b0) * min(1.0, v)
        else:
            s += wbar(j, b0) / (4 * B * B)
    return s

def S1(q0, tau, M0, al=AL):
    m0 = 3 * M0; b0 = m0 + 1
    t0 = (al * m0 - 6) / 2
    s = 0.0
    for j in range(1, 6):
        if j % 3: p, r = j, 3
        else: p, r = 1, 1
        extra = (r - 1) * r * r / t0 ** 2
        if p % q0 == 0:
            i = p // q0
            z = i * abs(tau) / (m0 * r)
            v = (sinc2(0.5 * al * i * tau / r) + 3 * pi * z) * kap(z)
            s += wbar(j, b0) * r ** -0.5 * (min(1.0, v) + extra)
        else:
            s += wbar(j, b0) * r ** -0.5 * (1 / (4 * B * B) + extra)
    return s

def lists(M0, al=AL):
    m0 = 3 * M0
    E3 = Ebar(m0, 3, al); E1 = Ebar(m0, 1, al)
    out3 = []; out1 = {1: [], 2: [], 4: [], 5: []}
    tmax = int(B / (1.5 * al - 3 / M0)) + 1
    for q0 in range(1, 6):
        for t in range(1, tmax + 1):
            if gcd(q0, t) != 1: continue
            if S3(q0, t, M0, al) >= 0.5 - E3: out3.append((q0, t))
    taumax = int(3 * B / (0.5 * al - 3 / m0)) + 1
    for q0 in (1, 2, 4, 5):
        for tau in range(1, taumax + 1):
            if gcd(q0, tau) != 1 or tau % 3 == 0: continue
            if S1(q0, tau, M0, al) >= 0.5 - E1: out1[q0].append(tau)
    return E3, E1, out3, out1

# ---- Theorem A1 (*1)
def epsS_A1(lam3, M, al=AL, R=60, N=100):
    T2r = al / 2 - 2 / M          # lower bound for T2/M
    T3r = lam3 / 2 - 4 / M        # lower bound for T3/M
    kfac = (1 - (pi * (R + 1) / M) ** 2 / 6) ** -2
    tw = T2r * pi * N * (1 - (pi * N / M) ** 2 / 6)   # lower bound T2 sin(pi N/M)
    mf = min(1.0, 1 / tw ** 2)
    s = 0.0
    for r in range(1, R + 1):
        s += 2 * (sinc2(r * lam3 / 2) + 4 * pi * r / M) * kfac * mf
    tail = (1 - T2r) / (T2r * T3r ** 2 * pi ** 2 * (R + 1) ** 2) * kfac
    return s + tail

def A1_consts(tau, M0, al=AL):
    m0 = 3 * M0
    Dt = al * tau - 7 * tau / m0
    gt = 1 - Dt
    lam = min(Dt, (1 - max(0, gt) / 2) / 2)
    lam3 = 1 - lam - max(0, gt) / 2
    return lam, lam3

def A1_holds(tau, M0, al=AL):
    lam, lam3 = A1_consts(tau, M0, al)
    M = M0
    eps = epsS_A1(lam3, M, al)
    lhs = (lam / (2 * tau) - 1 / M) * (al / 2 - 2 / M) * (lam3 / 2 - 4 / M) * (1 - eps)
    rhs = (1 + 8 / sqrt(M)) / sqrt(M)
    return lhs > rhs, lhs / rhs, eps

def least(pred, lo, hi):
    assert pred(hi) and not pred(lo)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if pred(mid): hi = mid
        else: lo = mid
    return hi

if __name__ == "__main__":
    for M0 in (3700000, 7875024, 44184955):
        E3, E1, o3, o1 = lists(M0)
        print("M0", M0, "Ebar3 %.6f Ebar1 %.6f" % (E3, E1))
        print("  3|x:", o3)
        for q in o1:
            print("  q0=%d: %d values, max %s: %s" % (q, len(o1[q]), max(o1[q]) if o1[q] else None, o1[q]))
    for tau in (1, 2, 4, 5, 7, 8, 10, 11):
        th = least(lambda M: A1_holds(tau, M)[0], 10 ** 6, 10 ** 9)
        r = A1_holds(tau, th)
        print("A1 tau=%d threshold %d ratio %.12f eps %.5f consts %s; at th-1: %s" % (tau, th, r[1], r[2], A1_consts(tau, th), A1_holds(tau, th - 1)[1]))
