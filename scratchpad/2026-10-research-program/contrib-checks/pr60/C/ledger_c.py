#!/usr/bin/env python3
"""Referee C, PR 60 (smooth-interior): own rigorous evaluation of the projection ledger at m = M = 10^16.

Written from XII15 §§5-8 and PROOF.md §2.2-2.3 of the contribution (the contributed bounds.py was read, not run,
not copied). Arithmetic: exact Fractions for every scalar; the Fourier series S_0, S_1/2 of the trapezoids are
partial sums of N terms evaluated in integer fixed point (scale 2^64) with directed rounding, sin(pi x) enclosed by
alternating Taylor partial sums (x reduced exactly to [0, 1/2] by integer arithmetic), plus the tail bounds of XII15
§5 (sum_{n>N} n^-2 <= 1/N, sum_{n>N} n^-3/2 <= 2/sqrt N). Every quantity is an interval [lo, hi]; a margin
LHS - RHS is reported as [LHS_lo - RHS_hi, LHS_hi - RHS_lo] (the left end is the rigorous margin).
Usage: python3 ledger_c.py N
"""
import sys, time
from fractions import Fraction as Fr
from math import isqrt

SC = 64
ONE = 1 << SC
PI = Fr("3.14159265358979323846264338327950288419716939937510")
PI_LO, PI_HI = PI - Fr(1, 10**49), PI + Fr(1, 10**49)
PIF_LO = (PI_LO.numerator << SC) // PI_LO.denominator      # <= pi*2^64
PIF_HI = PIF_LO + 1                                          # >= pi*2^64
HALFPI_LO = PIF_LO >> 1                                      # <= (pi/2)*2^64
KT = 16                                                      # Taylor terms 0..KT


def _taylor(T, upper):
    """Directed-rounded alternating partial sum of sin at theta = T/2^64 (0 < theta <= pi/2).
    upper=True: ends on a positive term, positive terms rounded up, negative terms rounded down (>= sin).
    upper=False: ends on a negative term, positive terms down, negative terms up (<= sin)."""
    T2 = T * T
    hi = lo = T              # upper and lower bounds of term k (scale 2^64)
    acc = T
    last = KT if upper else KT + 1
    for k in range(1, last + 1):
        dv = (ONE * ONE) * (2 * k) * (2 * k + 1)
        hi = -((-hi * T2) // dv)
        lo = (lo * T2) // dv
        if k % 2:  # negative term
            acc -= lo if upper else hi
        else:
            acc += hi if upper else lo
    return acc


def sin_pi(r, den):
    """(lo, hi) bounds on sin(pi*r/den)*2^64 for integers 0 <= r/den <= 1/2."""
    if r == 0:
        return 0, 0
    if 2 * r == den:
        return ONE, ONE
    q, rem = divmod(r << SC, den)
    xlo, xhi = q, q + (1 if rem else 0)
    tlo = (PIF_LO * xlo) >> SC
    thi = -((-(PIF_HI * xhi)) >> SC)
    lo = max(0, _taylor(tlo, False)) if tlo > 0 else 0
    hi = ONE if thi >= HALFPI_LO else min(ONE, _taylor(thi, True) + 1)
    return lo, hi


def norms(a, bw, N):
    """Intervals for S_0(a, bw), S_1/2(a, bw): S_h = 2 sum_{n>=1} n^h |sin(pi a n) sin(pi bw n)| / (pi^2 bw n^2)."""
    assert 0 < bw <= a and a + bw < 1, (a, bw)
    an, ad = a.numerator, a.denominator
    bn, bd = bw.numerator, bw.denominator
    s0l = s0h = shl = shh = 0
    for n in range(1, N + 1):
        ra = (an * n) % ad
        ra = min(ra, ad - ra)
        rb = (bn * n) % bd
        rb = min(rb, bd - rb)
        al, ah = sin_pi(ra, ad)
        bl, bh = sin_pi(rb, bd)
        n2 = n * n
        Ph, Pl = ah * bh, al * bl
        s0h += -((-Ph) // n2)
        s0l += Pl // n2
        rq = isqrt(n << (2 * SC))
        shh += -((-Ph * (rq + 1)) // n2)
        shl += (Pl * rq) // n2
    S0 = (Fr(2 * s0l, ONE**2) / (PI_HI**2 * bw),
          Fr(2 * s0h, ONE**2) / (PI_LO**2 * bw) + Fr(2) / (PI_LO**2 * bw * N))
    Sh = (Fr(2 * shl, ONE**3) / (PI_HI**2 * bw),
          Fr(2 * shh, ONE**3) / (PI_LO**2 * bw) + Fr(4) / (PI_LO**2 * bw * isqrt(N)))
    return S0, Sh


def root(x, k):
    """(lo, hi) Fraction bounds on x^(1/k), k in {2, 4}, x a positive Fraction."""
    S = 1 << 80
    v = (x.numerator * S**k) // x.denominator
    r = isqrt(v) if k == 2 else isqrt(isqrt(v))
    return Fr(r, S), Fr(r + 1, S)


M = 10**16
ALPHA = Fr(888, 10**4)
IOTA = Fr(88799, 10**6)
S0FAC = Fr(4439, 10**5)
DD = {1: 1, 4: 8, 8: 8, 9: 27}
assert IOTA < ALPHA - Fr(5, M)


def err(g, Q, w, p, bU, bP, T, N):
    """Interval of Err = sqrt(Q) (d/M)^(1/4) B1 + sqrt(M) B0 / T, and the norms."""
    d = DD[g]
    (u0l, u0h), (u1l, u1h) = norms(w, bU, N)
    (v0l, v0h), (v1l, v1h) = norms(p, bP, N)
    B0 = ((w + u0l) * (1 - p + v0l) - w * (1 - p), (w + u0h) * (1 - p + v0h) - w * (1 - p))
    B1 = (u1l * (1 - p + v0l) + (w + u0l) * v1l, u1h * (1 - p + v0h) + (w + u0h) * v1h)
    qr = root(Fr(Q), 2)
    fr = root(Fr(d, M), 4)
    sm = 10**8
    lo = qr[0] * fr[0] * B1[0] + sm * B0[0] / T
    hi = qr[1] * fr[1] * B1[1] + sm * B0[1] / T
    return (lo, hi), B0, B1, (u0h, u1h, v0h, v1h)


def fmt(x):
    return "%.6e" % float(x)


rows_out = []


def report(name, L, R, extra=""):
    lo, hi = L[0] - R[1], L[1] - R[0]
    ok = lo > 0
    rows_out.append((name, L, R, lo, hi, ok))
    print("%-34s LHS [%s, %s]  RHS [%s, %s]  margin [%s, %s]  ratio_lo %.4f  %s %s" % (
        name, fmt(L[0]), fmt(L[1]), fmt(R[0]), fmt(R[1]), fmt(lo), fmt(hi), float(L[0] / R[1]),
        "OK" if ok else "FAIL", extra), flush=True)


def pass1(N):
    Q1, kap = 80, 400
    a0, be, ga = Fr("0.026"), Fr("0.012"), Fr("0.009")
    e1 = 1 / (kap * S0FAC)
    lam = (a0 * (1 - PI_HI**2 * e1**2 / 6) - (1 + PI_HI**2 * e1**2 / 4) / (3 * a0 * Q1**2),
           a0 * (1 - PI_LO**2 * e1**2 / 6) - (1 + PI_LO**2 * e1**2 / 4) / (3 * a0 * Q1**2))
    T = S0FAC * M
    for g in (4, 8, 9):
        d = DD[g]
        assert g * a0 < 1 and M > d * Q1 and M >= max(d, Fr(g**4, d))
        w = g * (IOTA - be)
        p = g * (a0 + ga + Fr(2, M))
        R, B0, B1, nn = err(g, 1, w, p, g * be, g * ga, T, N)
        L = ((w - p) * lam[0], (w - p) * lam[1])
        report("P1 g=%d" % g, L, R, "B0<=%.4f B1<=%.4f" % (float(B0[1]), float(B1[1])))


def pass2(g, qa, qb, ua, ub, rho, x0, y0, z0, N, Mv=M, quiet=False):
    rho, x0, y0, z0 = map(Fr, (rho, x0, y0, z0))
    d = DD[g]
    a1 = ALPHA - 2 * rho - Fr(9, Mv)
    v0 = max(Fr(0), 1 - a1 * ua) / (2 * qa) + Fr(ub, 2 * Mv)
    room = IOTA - v0
    be, ga, nu = x0 * room, y0 * room, z0 * room
    w = g * (IOTA - be)
    p = g * (v0 + nu + ga + Fr(2, Mv))
    # admissibility (XII15 Prop. 2): g*tbar < 1, support of P < 1, support of U = g*iota < 1, widths <= integrals
    assert g * (v0 + nu) < 1 and p + g * ga < 1 and w + g * be < 1 and g * be <= w and g * ga <= p
    assert Mv >= qb * qb * max(d, Fr(g**4, d))
    mn = min(nu / ub, rho / qb)
    T2 = (Mv * mn.numerator) // mn.denominator      # floor(M*min) <= T2(m) for every m >= M and every (Q,U) in box
    assert T2 >= 1
    # the progression stays in the window: 2*rho < alpha - 7/M
    assert 2 * rho < ALPHA - Fr(7, Mv)
    R, B0, B1, nn = err(g, qb, w, p, g * be, g * ga, Fr(T2), N)
    L = (w - p, w - p)
    if not quiet:
        report("P2 g=%d Q%d-%d U%d-%d" % (g, qa, qb, ua, ub), L, R,
               "B0<=%.4f B1<=%.4f T2=%d" % (float(B0[1]), float(B1[1]), T2))
    return L, R, B0, B1, (w, p, g * be, g * ga, T2)


def main():
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 131072
    t0 = time.time()
    print("N =", N)
    pass1(N)
    dash = (".0005", ".23", ".23", ".09")
    pass2(1, 80, 248, 1, 900, ".006", ".25", ".18", ".06", N)
    pass2(1, 40, 79, 1, 900, ".003", ".22", ".19", ".08", N)
    pass2(1, 16, 39, 1, 900, ".002", ".20", ".18", ".10", N)
    for g in (4, 8, 9):
        pass2(g, 16, 80, 1, 400, *dash, N)
    for g in (1, 4, 8, 9):
        pass2(g, 1, 15, 12, 900 if g == 1 else 400, *dash, N)
        pass2(g, 12, 15, 1, 11, *dash, N)
        pass2(g, 6, 15, 6 if g == 1 else 3, 11, *dash, N)
    for g in (4, 9):
        pass2(g, 3, 5, 6, 11, *dash, N)
    print("lines:", len(rows_out), "failures:", sum(1 for r in rows_out if not r[5]))
    worst = min(rows_out, key=lambda r: r[1][0] / r[2][1])
    print("binding (least LHS_lo/RHS_hi):", worst[0], "margin [%s, %s]" % (fmt(worst[3]), fmt(worst[4])))
    print("time %.1f s" % (time.time() - t0))


if __name__ == "__main__":
    main()
