#!/usr/bin/env python3
"""Rigorous re-evaluation of the threshold inequalities of XII-13 (Proposition A lists, Theorems A3, A1, B) in
interval arithmetic: decimal.Decimal at 50 digits, every operation correctly rounded then widened outward by one unit
in the last place (next_minus / next_plus), pi as an enclosing interval, sin by its Taylor series with an explicit
remainder bound, all inputs exact rationals.  No decision is taken on a floating-point value: an inequality counts as
holding only if the whole interval is on the right side.

The formulas are those of PROOF.md sections 3, 5, 6, 7 as implemented in lib13.py (geomA3, epsS_uniform, thrA3_holds,
geomA1, epsS_prof, thrA1_holds, hann_h, hann2_h, hann_env_tail, hann2_env_tail, errU, err2U, DbarU, certU3, Ebar,
S1, S3, table1, table3), re-typed with every float literal read as the decimal it denotes."""
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import gcd
getcontext().prec = 50

class I:
    __slots__ = ('lo', 'hi')
    def __init__(s, lo, hi=None):
        s.lo = lo; s.hi = lo if hi is None else hi
        assert s.lo <= s.hi
    @staticmethod
    def q(x):                       # exact rational -> enclosing interval
        x = F(x)
        if x.denominator == 1: return I(D(x.numerator))
        v = D(x.numerator) / D(x.denominator)
        return I(v.next_minus(), v.next_plus())
    def __add__(a, b):
        b = b if isinstance(b, I) else I.q(b); return I((a.lo + b.lo).next_minus(), (a.hi + b.hi).next_plus())
    __radd__ = __add__
    def __neg__(a): return I(-a.hi, -a.lo)
    def __sub__(a, b): b = b if isinstance(b, I) else I.q(b); return a + (-b)
    def __rsub__(a, b): return I.q(b) + (-a)
    def __mul__(a, b):
        b = b if isinstance(b, I) else I.q(b)
        p = [a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi]
        return I(min(p).next_minus(), max(p).next_plus())
    __rmul__ = __mul__
    def __truediv__(a, b):
        b = b if isinstance(b, I) else I.q(b)
        assert b.lo > 0 or b.hi < 0, 'division by an interval containing 0'
        p = [a.lo / b.lo, a.lo / b.hi, a.hi / b.lo, a.hi / b.hi]
        return I(min(p).next_minus(), max(p).next_plus())
    def __rtruediv__(a, b): return I.q(b) / a
    def sqrt(a):
        assert a.lo >= 0
        return I(a.lo.sqrt().next_minus() if a.lo > 0 else D(0), a.hi.sqrt().next_plus())
    def sq(a):
        if a.lo >= 0: return a * a
        if a.hi <= 0: return (-a) * (-a)
        m = max(-a.lo, a.hi); return I(D(0), (m * m).next_plus())
    def abs(a):
        if a.lo >= 0: return a
        if a.hi <= 0: return -a
        return I(D(0), max(-a.lo, a.hi))
    def __repr__(s): return '[%s, %s]' % (format(s.lo, '.15e'), format(s.hi, '.15e'))

def imin(*xs):
    xs = [x if isinstance(x, I) else I.q(x) for x in xs]
    return I(min(x.lo for x in xs), min(x.hi for x in xs))

PI = I(D('3.14159265358979323846264338327950288419716939937510'), D('3.14159265358979323846264338327950288419716939937511'))

def sinpi(u):
    """sin(pi u) for an exact rational u."""
    u = F(u) % 2; sg = 1
    if u >= 1: sg = -1; u -= 1
    if u > F(1, 2): u = 1 - u
    if u == 0: return I(D(0))
    x = PI * I.q(u)                 # 0 < x <= pi/2
    term = x; s = x; x2 = x * x; k = 1
    while True:
        term = term * x2 / I.q((2 * k) * (2 * k + 1)); k += 1
        s = s + (term if k % 2 else -term)
        if term.hi < D('1e-60'): break
    nxt = term * x2 / I.q((2 * k) * (2 * k + 1))      # alternating, decreasing: |remainder| <= next term
    s = I((s.lo - nxt.hi).next_minus(), (s.hi + nxt.hi).next_plus())
    return s if sg > 0 else -s

def sinc(u):
    u = F(u)
    if u == 0: return I(D(1))
    return sinpi(u) / (PI * I.q(u))

def kappa(z):
    z = abs(F(z))
    if z == 0: return I(D(1))
    return ((PI * I.q(z)) / sinpi(z)).sq()

AL = F(7, 100); BE = F(13, 100); B = 20

def Ftr(t):
    t = abs(F(t))
    if t >= 2: return I(D(0))
    return (2 - t + sinpi(t) / PI) / 4

def wbar(j, b0): return 2 * Ftr(F(j, 3)) + F(5, 3 * b0)

def Ebar(m, d, al):
    b = m + 1; t = (al * m - 6) / 2
    return (I.q(F(m, d)).sqrt() / I.q(t)) * (I.q(2 * b / t) - F(1, 2)) + 3 * PI * PI / I.q(4 * b ** 3)

# ---------------- Proposition A
def pr(j):
    g = gcd(j, 3); return j // g, 3 // g

def S3(q0, t, M0, al):
    b0 = 3 * M0 + 1; th = F(3, 2) * al; tot = I(D(0)); i = 1
    while i * q0 <= 5:
        val = (sinc(th * i * abs(t)).sq() + 3 * PI * I.q(F(i * abs(t), M0))) * kappa(F(i * abs(t), M0))
        tot = tot + wbar(i * q0, b0) * imin(1, val); i += 1
    tail = I(D(0))
    for j in range(1, 6):
        if j % q0: tail = tail + wbar(j, b0)
    return tot + tail / (4 * B * B)

def S3_empty(M0):
    b0 = 3 * M0 + 1; s = I(D(0))
    for j in range(1, 6): s = s + wbar(j, b0)
    return s / (4 * B * B)

def S1(q0, tau, M0, al):
    m0 = 3 * M0; b0 = m0 + 1; th = al / 2; Tlow = (al * m0 - 6) / 2
    tot = I(D(0)); tail = I(D(0))
    for j in range(1, 6):
        p, r = pr(j)
        w = wbar(j, b0) / I.q(r).sqrt()
        extra = F((r - 1) * r * r) / Tlow ** 2
        if p % q0 == 0:
            i = p // q0
            val = (sinc(th * i * abs(tau) / r).sq() + 3 * PI * I.q(F(i * abs(tau), m0 * r))) * kappa(F(i * abs(tau), m0 * r))
            tot = tot + w * (imin(1, val) + extra)
        else:
            tail = tail + w * (F(1, 4 * B * B) + extra)
    return tot + tail

def S1_empty(M0, al):
    m0 = 3 * M0; b0 = m0 + 1; Tlow = (al * m0 - 6) / 2; s = I(D(0))
    for j in range(1, 6):
        r = pr(j)[1]
        s = s + wbar(j, b0) / I.q(r).sqrt() * (F(1, 4 * B * B) + F((r - 1) * r * r) / Tlow ** 2)
    return s

def lists(M0, al, out):
    thr3 = F(1, 2) - Ebar(3 * M0, 3, al); thr1 = F(1, 2) - Ebar(3 * M0, 1, al)
    out('Proposition A at M0 = %d: 1/2 - Ebar_3 in %s, 1/2 - Ebar_1 in %s' % (M0, thr3, thr1))
    e3, e1 = S3_empty(M0), S1_empty(M0, al)
    out('   case (a) excluded: S3_empty %s < thr3: %s; S1_empty %s < thr1: %s' % (e3, e3.hi < thr3.lo, e1, e1.hi < thr1.lo))
    res = {}
    for kind, thr, tmax, rng, f in (
            ('3|x', thr3, int(F(B) / (F(3, 2) * al - F(3, M0))) + 1, range(1, 6), lambda q, t: S3(q, t, M0, al)),
            ('3!|x', thr1, int(F(3 * B) / (al / 2 - F(3, 3 * M0))) + 1, (1, 2, 4, 5), lambda q, t: S1(q, t, M0, al))):
        listed = []; undecided = []; closest = None
        for q in rng:
            for t in range(1, tmax + 1):
                if gcd(q, t) != 1 or (kind == '3!|x' and t % 3 == 0): continue
                s = f(q, t)
                if s.lo >= thr.hi: listed.append((q, t)); gap = s.lo - thr.hi
                elif s.hi < thr.lo: gap = thr.lo - s.hi
                else: undecided.append((q, t)); gap = D(0)
                if closest is None or gap < closest[0]: closest = (gap, q, t, s)
        res[kind] = listed
        out('   %s: candidates |t| <= %d, listed %d, undecided %s; closest to the threshold: (%d; %d) S in %s, gap %.3e' % (
            kind, tmax, len(listed), undecided, closest[1], closest[2], closest[3], closest[0]))
    return res

# ---------------- Theorem A3
def geomA3(q0, t, M0, al):
    at = abs(t); Dinf = 9 * al * at / q0; ginf = F(3, q0) - Dinf; epsg = F(3 * at * (6 + 2 * q0), q0 * M0)
    ell = min(F(1, 2), (1 - (ginf + epsg) / 2) / 2, Dinf - epsg)
    return ell

def epsS(tau3, c2, M0, prof):
    Rcut = len(prof)
    kap = 1 / (1 - (PI * I.q(F(Rcut + 1, M0))).sq() / 6).sq()
    tot = I(D(0))
    for r in range(1, Rcut + 1):
        s2 = sinc(r * tau3).sq() + PI * I.q(F(4 * r, M0))
        fej = imin(1, s2 * kap)
        nu = prof[r - 1]
        f = imin(1, (1 / (PI * I.q(nu * (c2 - F(2, M0))) * (1 - (PI * I.q(F(nu, M0))).sq() / 6))).sq())
        tot = tot + 2 * fej * f
    tail = I.q(1 - c2 + F(2, M0)) / (I.q((c2 - F(2, M0)) * (tau3 - F(4, M0)) ** 2 * (Rcut + 1) ** 2) * PI * PI) * kap
    return tot + tail

def ratio_A3(q0, t, M0, R, N, al):
    at = abs(t); ell = geomA3(q0, t, M0, al)
    assert ell > F(16, M0)
    c2 = F(3, 2) * al
    e = epsS(ell / 2, c2, M0, [N] * R)
    lhs = I.q((ell / (6 * at) - F(1, M0)) * (c2 - F(2, M0)) * (ell / 2 - F(4, M0))) * (1 - e)
    sM = I.q(M0).sqrt()
    rhs = (1 + 8 / sM) / sM
    return lhs / rhs

# ---------------- Theorem A1
def ratio_A1(tau, M0, al, prof):
    at = abs(tau); m0 = 3 * M0
    Dt = al * at - F(7 * at, m0); gt = 1 - Dt
    lam = min(Dt, (1 - max(F(0), gt) / 2) / 2); lam3 = 1 - lam - max(F(0), gt) / 2
    assert lam > 0 and lam3 > F(16, M0)
    c2 = al / 2
    e = epsS(lam3 / 2, c2, M0, prof)
    lhs = I.q((lam / (2 * at) - F(1, M0)) * (c2 - F(2, M0)) * (lam3 / 2 - F(4, M0))) * (1 - e)
    sM = I.q(M0).sqrt()
    return lhs / ((1 + 8 / sM) / sM)

# ---------------- Theorem B
ETA = F(3, 100000)
def hann_h(w):
    w = abs(F(w))
    if w == 1: return I(D(1) / 2)
    if w == 0: return I(D(1))
    return (sinpi(w) / (PI * I.q(w)) / I.q(1 - w * w)).abs()
def hann2_h(w):
    w = F(w)
    v = F(3, 8) * sinc(w) + F(1, 4) * (sinc(w - 1) + sinc(w + 1)) + F(1, 16) * (sinc(w - 2) + sinc(w + 2))
    return v.abs() / F(3, 8)

RMAX = 100000
def env_tail(R0, j):
    jp = F(j, 3); c = F(4000001, 1000000); s = I(D(0)); d6 = F(1, 1000000)
    for r in range(R0 + 1, RMAX + 1):
        for u in (r - jp, r + jp - d6):
            s = s + 1 / I.q(u * (u * u - c))
    return s * F(8005, 1000) / PI + F(8006, 1000) / (PI * I.q((RMAX - 3) ** 2)) + F(1, 10 ** 8)
def env2_tail(R0):
    s = I(D(0)); c = F(4000001, 1000000)
    for r in range(R0 + 1, RMAX + 1):
        s = s + 1 / I.q((r - c) ** 5)
    return s * 2 * F(12801, 100) / PI + F(1, 10 ** 8)

_V = {}
def uniV(R0):
    if R0 in _V: return _V[R0]
    cb = {j: [(hann_h(F(r * 3 - j, 6)) + ETA, hann_h(F(-r * 3 - j, 6)) + ETA) for r in range(R0 + 1)] for j in range(6)}
    tl = {j: env_tail(R0, j) for j in range(6)}
    c2 = [hann2_h(F(r, 2)) + ETA for r in range(R0 + 1)]
    _V[R0] = (cb, tl, c2, env2_tail(R0)); return _V[R0]

K0 = 1 / sinpi(F(1, 3))
def errU(M0, al, R0, j, prof):
    cb, tl, c2, t2 = uniV(R0); m0 = 3 * M0
    mu0 = 1 / (2 * (al / 2 - F(3, m0))); t0 = (al * m0 - 6) / 2
    tot = tl[j]
    if j % 3: tot = tot + K0 * cb[j][0][0] / I.q(t0)
    for r in range(1, R0 + 1):
        tot = tot + (cb[j][r][0] + cb[j][r][1]) * min(F(1), mu0 / prof[r - 1])
    return tot
def err2U(M0, al, R0, prof):
    cb, tl, c2, t2 = uniV(R0); m0 = 3 * M0; mu0 = 1 / (2 * (al / 2 - F(3, m0)))
    tot = t2
    for r in range(1, R0 + 1): tot = tot + 2 * c2[r] * min(F(1), mu0 / prof[r - 1])
    return tot
def DbarU(tau, M0, al):
    m0 = 3 * M0; at = abs(tau)
    v1 = (sinc(al * at / 2).sq() + 3 * PI * I.q(F(at, m0))) * kappa(F(at, m0))
    v2 = I.q((1 / ((al - F(6, m0)) * at)) ** 2)
    return imin(1, v1, v2)
def certU3(M0, al, R0, prof):
    m0 = 3 * M0; b0 = m0 + 1; t0 = (al * m0 - 6) / 2
    e0 = errU(M0, al, R0, 0, prof); e2 = err2U(M0, al, R0, prof)
    assert e0.hi < 1
    res = I(D(0)); s3 = I.q(3).sqrt()
    for j in (1, 2, 4, 5):
        PQ = imin(1, errU(M0, al, R0, j, prof) / (1 - e0)).sq()
        res = res + wbar(j, b0) / s3 * (1 + F(18) / t0 ** 2) * PQ
    cb = uniV(R0)[0]
    p3 = imin(1, (cb[3][0][0] + errU(M0, al, R0, 3, prof)) / (1 - e0))
    c3 = wbar(3, b0) * p3.sq()
    Xi = (1 + e2) / (1 - e0).sq() / I.q(1 - F(1, m0 * m0)).sqrt()
    nonres = I.q(m0).sqrt() / I.q(t0) * (3 * b0 * Xi / I.q(t0) - F(1, 2)) + 3 * PI * PI / I.q(4 * b0 ** 3)
    return res, c3, nonres

PROF_V = [2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34]
