"""Referee A, PR 100 (box-descent): independent recomputation of PROOF.md §§1-5, written from the text.

Directed rational / fixed-point arithmetic. The NB ledger quantities (main, base, axis, tail, joint) and the
direction caps of NB (4) come from our own referee code of PR 96 (ledger96.py = contrib-checks/pr96/A/ledger.py,
interval arithmetic at 2^-128), called with the threshold mu_0 of this PR.
Usage: python3 descentA.py g d mode     mode = theirs (kept set = contributor's table) or own (kept set = mine)
Needs ./offmax (compiled offmax.c).
"""
import sys, subprocess, json
from fractions import Fraction as F
from math import gcd, isqrt
from functools import lru_cache
import ledger96 as LG
import os

M = int(os.environ.get('PR100_M', '16000000'))
ONE = LG.ONE
pi_lo, pi_hi = F(LG.PI.lo, ONE), F(LG.PI.hi, ONE)
a = F(1, 2) - F(1, M)
T0 = F(M, 20) - 3
Y0 = 2 * a / 3
Yhi = 1 / (2 * pi_lo ** 2 * a * a)
C = F(203, 1000)
c = F(668, 100)
assert 1 / (pi_lo ** 2 * a) < C          # H(xi) <= C/xi^2
assert F(M) / (3 * T0) < c               # m/(3T) < c for all m >= M (decreasing in m)
assert 4096 * 300 / F(M) <= F(1, 6)  # ||j beta|| >= 1/(2Q) off multiples; lt/m <= 1/6 on multiples

step = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}
stages = [(36, 145), (22, 84), (17, 68), (14, 58), (0, 0)]
mu0 = {(3, 3): 2000, (4, 4): 2400, (4, 8): 1000, (7, 7): 2400, (8, 8): 2000, (9, 9): 3000, (9, 27): 980}
table = {(3, 3): [24, 15, 9], (4, 4): [28, 22, 16, 10], (4, 8): [30, 24, 18, 10],
         (7, 7): [28, 21, 21, 14, 14, 7, 7, 7], (8, 8): [24, 24, 16, 16, 16, 8, 8, 8],
         (9, 9): [27, 24, 21, 18, 18, 15, 12, 9, 9, 6],
         (9, 27): [42, 36, 33, 30, 27, 24, 21, 15, 12, 9, 6]}

SH = 1 << 64


def up64(x):  # upward fixed point 2^-64 as Fraction
    x = F(x)
    return F(-((-x.numerator * SH) // x.denominator), SH)


def rinv_hi(D):  # >= 1/sqrt(D)
    return F(isqrt((1 << 128) // D) + 1, SH)


def sqrt_hi(x):
    x = F(x)
    v = isqrt((x.numerator << 128) // x.denominator) + 1
    return F(v, SH)


def sqrt_lo(x):
    x = F(x)
    return F(isqrt((x.numerator << 128) // x.denominator), SH)


def sin_iv(x):  # interval for |sin(pi x)| as Fractions
    v = LG.abssin_pi(F(x))
    return F(v.lo, ONE), F(v.hi, ONE)


# ---------- the origin bound (2) ----------
@lru_cache(None)
def Hiv(xi):  # interval for H(xi) = a sinc^2(a xi)
    if xi == 0:
        return a, a
    lo, hi = sin_iv(a * xi)
    return lo * lo / (pi_hi ** 2 * a * xi * xi), min(a, hi * hi / (pi_lo ** 2 * a * xi * xi))


@lru_cache(None)
def rowsums(g, q):
    P1 = [F(0), F(0)]
    P2 = [F(0), F(0)]
    for l in range(1, 4096 // q + 1):
        lo, hi = Hiv(F(l * q, g))
        P1[0] += lo * lo; P1[1] += hi * hi
        P2[0] += lo * lo / (l * l); P2[1] += hi * hi / (l * l)
    return up64(P1[0]) - F(1, SH), up64(P1[1]), up64(P2[0]) - F(1, SH), up64(P2[1])


def origin(g, q, t):
    """(lo, hi) of the expression (2) of PROOF.md."""
    w = F(76, 1000) * g
    p1l, p1h, p2l, p2h = rowsums(g, q)
    rest = w * (Y0 * (F(q) / T0) ** 2 + 2 * C * C * g ** 3 / (3 * F(4096) ** 3))
    hi = 2 * w / g * min(p1h, (c / t) ** 2 * p2h) + rest
    lo = 2 * w / g * min(p1l, (c / t) ** 2 * p2l) + rest
    return lo, hi


# ---------- x_j upper bounds ----------
def xcoef(g):
    w = F(76, 1000) * g
    h = F(23999, 1000000) * g
    x = [w]
    for j in range(1, 4097):
        s1 = sin_iv(w * j)[1]; s2 = sin_iv(h * j)[1]
        x.append(up64(s1 * s2 / (pi_lo ** 2 * h * j * j)))
    return x


# ---------- off (§2) ----------
def off_costs(g, d, caps, x, s_lo):
    SC = 10 ** 12
    data = []
    for (L, N), cap in sorted(caps.items()):
        wts = []
        for i in range(1, 65):
            for j in range(1, 65):
                v = 2 * x[j] * Yhi / (i * i)
                wts.append(-((-v.numerator * SC) // v.denominator))
        ntab = cap * 64 * (L + N) + 1
        costs = []
        slo_int = (s_lo.numerator * SC) // s_lo.denominator
        for n in range(ntab):
            # ceil(SC*sqrt(d n/M)) via integer sqrt of d n SC^2 / M
            num = d * n * SC * SC
            r = isqrt(num // M)
            if r * r * M < num:
                r += 1
            costs.append(max(0, r - slo_int))
        data.append('%d %d %d %d' % (L, N, cap, ntab))
        data.append(' '.join(map(str, wts)))
        data.append(' '.join(map(str, costs)))
    out = subprocess.run(['./offmax'], input='\n'.join(data) + '\n', capture_output=True, text=True, check=True)
    lines = out.stdout.strip().split('\n')
    res = {}
    for ((L, N), cap), ln in zip(sorted(caps.items()), lines):
        vals = list(map(int, ln.split()))
        assert len(vals) == cap
        for r, v in enumerate(vals, 1):
            res[L, N, r] = F(v, SC * SC)
    return res


# ---------- §3/§4 single-harmonic charges ----------
def E(g, i, z):
    return C / (i + z) ** 2 * min(1, C / (g * z * z) + C / z)


def peakb(i):
    if i == 1:
        return F(165, 1000)
    if i == 2:
        return F(42, 1000)
    return 2 * C / (i * i)


@lru_cache(None)
def single(g, d, i, D, q, t):
    """upper bound of the cost of one harmonic per unit 2x_j weight (§4), times 1/sqrt(D)."""
    mass = Yhi / (i * i)
    best = mass
    if q and i <= 3:
        e = d // g
        p = peakb(i)
        J = F(q, 4)
        other = F(0)
        for b in range(5):
            z = (1 + 2 * b) * J / g - F(i, 2) - F(i, M)
            B1 = e * D * ((1 + 2 * b) * J + F(g * i, 2))
            assert F(1, 4 * B1) <= F(1, 6) and F(t * D, 4 * M) <= F(1, 6)
            fee = c * c * max(F(4, t), 4 * B1 * D / M) ** 2
            if z > 0:
                best = min(best, (p + other) / g + fee * mass + 2 * E(g, i, z))
                other += 2 * min(p, C * C / (z * (i + z)) ** 2)
            else:
                other += 2 * p
    return up64(best * rinv_hi(D))


def charge(g, d, L, N, r, q0, t0, x):
    tot = sum(2 * x[k * N] * single(g, d, k * L, r // gcd(k, r), q0, t0) for k in range(1, 33))
    return tot + Yhi / (pi_lo * N * L * L * 32 * 32)


# ---------- §5 resonant charges ----------
NMESH = 1 << 16
USIN = None


def init_sin():
    global USIN
    USIN = [LG.abssin_pi(F(k, NMESH)).hi for k in range(NMESH // 2 + 1)]  # scale 2^128 upper


A_INT = -((-a.numerator * SH) // a.denominator)
KH = (SH * pi_lo.denominator ** 2 * a.denominator + pi_lo.numerator ** 2 * a.numerator - 1) // (pi_lo.numerator ** 2 * a.numerator)  # >= 2^64/(pi^2 a)


def Hint(P, b):
    """upper bound for H(P/b) at scale 2^64 (integer)."""
    if P == 0:
        return A_INT
    num = P * (M - 2)
    den = 2 * M * b
    rr = num % den
    tt = min(rr, den - rr)
    k = (tt * NMESH + den - 1) // den
    s = USIN[k]
    v = -((-(s * s * KH * b * b)) // (P * P << 256))
    return min(A_INT, v)


@lru_cache(None)
def resonant(g, d, i, D, q, t, diag):
    e = d // g
    b = d * D
    sig = 2 - D % 2
    inc = q // gcd(q, sig)
    if (g, d) == (4, 8) and diag:
        inc = 2 * q
    plain = single(g, d, i, D, 0, 0)
    if 6 * (i + 4) * b * t > M:
        return plain
    err = -((-i * SH) // M)
    byres = {}
    Pmin = -((4 * b) // inc) * inc
    cDeq2 = (668 * D * e * q) ** 2
    for P in range(Pmin, (i + 4) * b + 1, inc):
        if gcd(P, D) != 1:
            continue
        assert -4 * b <= P <= (i + 4) * b
        wt = (Hint(P, b) + err) * (Hint(i * b - P, b) + err)  # scale 2^128
        if P:
            den = (100 * P * t) ** 2
            wt = min(wt, -((-wt * cDeq2) // den))
        key = P % (e * D)
        byres[key] = byres.get(key, 0) + wt
    frac = F(max(byres.values()) if byres else 0, g << 128)
    nonsmall = Yhi / (i * i) * (max(6, 4 * e * q) * c * D / M) ** 2
    tail = 2 * E(g, i, 4 - F(i, M))
    return min(plain, up64((frac + nonsmall + tail) * rinv_hi(D)))


# ---------- driver ----------
def main(g, d, mode):
    init_sin()
    w = F(76, 1000) * g
    Z0 = F(M, d)
    s_lo = sqrt_lo(Z0) / T0 - 1 / (4 * sqrt_lo(T0))
    o = LG.row(g, d, M, caps=F(mu0[g, d], 10 ** 6), verbose=True)
    ival = lambda v: (F(v.lo, ONE), F(v.hi, ONE))
    main_ = ival(o['main']); base = ival(o['base']); axis = ival(o['axis']); tail = ival(o['tail'])
    joint = ival(o['joint'])
    W_lo = main_[0] - base[1] - axis[1] - tail[1]
    mustar_lo = W_lo - joint[1]
    W_hi = main_[1] - base[0] - axis[0] - tail[0]
    mustar_hi = W_hi - joint[0]
    caps = o['caps']
    m0 = F(mu0[g, d], 10 ** 6)
    print('W in [%.1f, %.1f] ppm, mu* in [%.1f, %.1f] ppm' % (W_lo * 1e6, W_hi * 1e6, mustar_lo * 1e6, mustar_hi * 1e6))
    print('caps', dict(sorted(caps.items())), 'sum', sum(caps.values()), flush=True)
    allowed = {(q, t) for q, tb in enumerate(table[g, d], 1) for t in range(step[g], tb + 1, step[g])}
    kept = set(); trips = {s: [] for s in stages}
    minmargin_out = None; own_kept = set(); close = []
    for q in range(1, 65):
        for t in range(step[g], 301, step[g]):
            olo, ohi = origin(g, q, t)
            marg_lo = mustar_lo - ohi - m0      # rigorous lower bound of (mu* - O) - mu0
            marg_hi = mustar_hi - olo - m0
            if marg_lo < 0:
                own_kept.add((q, t))
            if marg_lo < 0 <= marg_hi or abs(marg_lo) < F(5, 10 ** 6):
                close.append((q, t, float(marg_lo * 1e6), float(marg_hi * 1e6)))
            if (q, t) not in allowed and (minmargin_out is None or marg_lo < minmargin_out[0]):
                minmargin_out = (marg_lo, q, t)
            k = (q, t) in allowed if mode == 'theirs' else marg_lo < 0
            if k:
                kept.add((q, t)); continue
            assert marg_lo >= 0, ('pair outside the kept set below threshold', q, t)
            st = next(s for s in stages if q > s[0] or t > s[1])
            trips[st].append((q, t, ohi))
    print('own kept == table:', own_kept == allowed, 'own-only', sorted(own_kept - allowed), 'table-only',
          sorted(allowed - own_kept))
    print('min margin (mu*-O-mu0) over pairs outside table: %.3f ppm at' % (minmargin_out[0] * 1e6), minmargin_out[1:])
    print('pairs with undecided threshold (ppm lo,hi):', close[:20], len(close), flush=True)
    x = xcoef(g)
    off = off_costs(g, d, caps, x, s_lo)
    print('off computed', len(off), flush=True)
    zero = {}
    highs = {}
    for st in stages:
        trip = trips[st]
        if not trip:
            highs[st] = None; continue
        q0, t0 = st
        qm = max(q for q, t, oo in trip); tm = max(t for q, t, oo in trip); om = max(oo for q, t, oo in trip)
        high = 0; worst = None; nsurv = 0; lefts = []; fails = []; gslack = None
        for (L, N, r), fee in off.items():
            if r % 5 == 0:
                continue
            ch = charge(g, d, L, N, r, q0, t0, x)
            if ch + fee + om < W_lo:
                sl = W_lo - (ch + fee + om)
                if gslack is None or sl < gslack[0]:
                    gslack = (sl, L, N, r)
                continue
            nsurv += 1
            mm = d * r * (L ** 3 * tm ** 2 + N ** 3 * g * qm ** 2)
            lefts.append((mm, L, N, r))
            if mm > high:
                high = mm; worst = (L, N, r)
            if mm >= M:
                fails.append((L, N, r, mm))
            if not os.environ.get('PR100_NOASSERT'):
                assert mm < M, ('(4) fails', g, d, st, L, N, r, mm)
            for q, t, oo in trip:
                if L ** 3 * t * t == g * N ** 3 * q * q and gcd(q, t) % 5:
                    zero.setdefault((L, N, q, t), []).append(r)
        highs[st] = (high, worst, nsurv, len(trip), qm, tm, float(om * 1e6))
        print('group', st, 'pairs', len(trip), 'qm,tm', qm, tm, 'Omax ppm %.1f' % (om * 1e6), 'surviving lines', nsurv,
              'largest left side', high, 'at', worst, 'top3', sorted(lefts, reverse=True)[:3], 'fails', len(fails), 'least slack of an eliminated line ppm %.2f at %s' % ((gslack[0] * 1e6, gslack[1:]) if gslack else (0, None)), flush=True)
    ncases = sum(len(v) for v in zero.values())
    print('zero cases (counting r):', ncases, 'tuples', sorted(zero), flush=True)
    extra = {}
    worstz = None
    worstel = None
    for (L, N, q, t), rs in sorted(zero.items()):
        for r in rs:
            val = 0
            for k in range(1, 33):
                D = r // gcd(k, r)
                u = resonant(g, d, k * L, D, q, t, L == N) if k <= 8 else single(g, d, k * L, D, 0, 0)
                val += 2 * x[k * N] * u
            full = val + Yhi / (pi_lo * N * L * L * 32 * 32)
            slack = W_lo - (full + off[L, N, r] + origin(g, q, t)[1])
            if worstz is None or slack < worstz[0]:
                worstz = (slack, L, N, q, t, r)
            if slack <= 0:
                extra.setdefault((L, N, q, t), []).append(r)
            elif worstel is None or slack < worstel[0]:
                worstel = (slack, L, N, q, t, r)
    print('zero survivors', {k: (len(v), max(v)) for k, v in extra.items()})
    if worstz:
        print('least zero-case slack ppm %.2f at' % (worstz[0] * 1e6), worstz[1:])
    if worstel:
        print('least slack of an eliminated zero case ppm %.2f at' % (worstel[0] * 1e6), worstel[1:])
    final = set(kept) | {(q, t) for (L, N, q, t) in extra}
    res = dict(g=g, d=d, mode=mode, kept=sorted(kept), own_kept=sorted(own_kept), final=sorted(final),
               zero_cases=ncases, zero_tuples=sorted(map(list, zero)), extra={str(k): v for k, v in extra.items()},
               highs={str(k): v for k, v in highs.items()}, caps={str(k): v for k, v in caps.items()},
               mustar_lo=float(mustar_lo), W_lo=float(W_lo))
    with open('res_%d_%d_%s.json' % (g, d, mode), 'w') as f:
        json.dump(res, f)
    print('final kept pairs', len(final), 'extra beyond origin set', sorted(set(final) - set(kept)), flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]), sys.argv[3])
