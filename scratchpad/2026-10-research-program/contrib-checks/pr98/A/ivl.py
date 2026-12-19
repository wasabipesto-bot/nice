"""Referee A, PR 96: independent interval recomputation of the ledger of PROOF.md §§1-5.

Fixed-point interval arithmetic (scale 2^P, outward rounding), written from the text.
Usage: python3 ledger.py [M] [mode]   mode = full (default) or quick (rows only, no caps)
Every quantity is an interval [lo, hi] enclosing the exact value defined in the text with y_i := Y/i^2
for i != 0 (as §5 prescribes), v = 1 - y_0, and exact infinite sums (u, H, K, U, V, u', axis).
mu_lo uses upper bounds for all costs (envelope tails); mu_hi uses lower bounds (truncations).
"""
import sys
from fractions import Fraction as F
from math import isqrt, gcd

P = 128
ONE = 1 << P


def fl(fr):  # floor(fr*ONE)
    fr = F(fr)
    return (fr.numerator * ONE) // fr.denominator


def ce(fr):
    fr = F(fr)
    return -((-fr.numerator * ONE) // fr.denominator)


class I:
    __slots__ = ('lo', 'hi')

    def __init__(s, lo, hi):
        assert lo <= hi, (lo, hi)
        s.lo, s.hi = lo, hi

    @staticmethod
    def q(fr):
        return I(fl(fr), ce(fr))

    def __add__(s, o):
        o = cv(o)
        return I(s.lo + o.lo, s.hi + o.hi)
    __radd__ = __add__

    def __sub__(s, o):
        o = cv(o)
        return I(s.lo - o.hi, s.hi - o.lo)

    def __rsub__(s, o):
        return cv(o) - s

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __mul__(s, o):
        o = cv(o)
        ps = [s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi]
        return I(min(ps) >> P, -((-max(ps)) >> P))
    __rmul__ = __mul__

    def __truediv__(s, o):
        o = cv(o)
        assert o.lo > 0 or o.hi < 0
        cands = []
        for a in (s.lo, s.hi):
            for b in (o.lo, o.hi):
                cands.append((a * ONE, b))
        lo = min((a // b) if b > 0 else ((-a) // (-b)) for a, b in cands)
        hi = max(-((-a) // b) if b > 0 else -((a) // (-b)) for a, b in cands)
        return I(lo, hi)

    def __rtruediv__(s, o):
        return cv(o) / s

    def pos(s):
        return I(max(0, s.lo), max(0, s.hi))

    def sqrt(s):
        assert s.lo >= 0
        lo = isqrt(s.lo * ONE)
        hi = isqrt(s.hi * ONE)
        if hi * hi < s.hi * ONE:
            hi += 1
        return I(lo, hi)

    def root(s, n):
        assert s.lo >= 0
        return I(iroot(s.lo * ONE ** (n - 1), n, False), iroot(s.hi * ONE ** (n - 1), n, True))

    def f(s):
        return s.lo / ONE, s.hi / ONE

    def __repr__(s):
        return '[%.9f, %.9f]' % s.f()


def cv(o):
    if isinstance(o, I):
        return o
    return I.q(F(o))


def iroot(x, n, up):
    # floor (or ceil) of x^(1/n) for integer x >= 0
    if x == 0:
        return 0
    r = 1 << ((x.bit_length() + n - 1) // n + 1)
    while True:
        y = ((n - 1) * r + x // r ** (n - 1)) // n
        if y >= r:
            break
        r = y
    while r ** n > x:
        r -= 1
    while (r + 1) ** n <= x:
        r += 1
    if up and r ** n < x:
        r += 1
    return r


def imax(a, b):
    return I(max(a.lo, b.lo), max(a.hi, b.hi))


# ---------- pi by Machin, alternating partial sums ----------
def atan_inv_bounds(n, K):
    s = F(0)
    parts = []
    for k in range(K):
        s += F((-1) ** k, (2 * k + 1) * n ** (2 * k + 1))
        parts.append(s)
    return min(parts[-1], parts[-2]), max(parts[-1], parts[-2])


a5 = atan_inv_bounds(5, 40)
a239 = atan_inv_bounds(239, 20)
PI = I(fl(16 * a5[0] - 4 * a239[1]), ce(16 * a5[1] - 4 * a239[0]))
assert PI.lo / ONE < 3.141592653589794 and PI.hi / ONE > 3.141592653589792
PI2 = PI * PI


def sin_fp(y, upper):
    """sin(y) for fixed-point integer y (value y/ONE) with 0 <= y <= 1.6; directed rounding."""
    y2d = (y * y) >> P
    y2u = -((-(y * y)) >> P)
    # alternating series with decreasing terms; even count of terms -> lower bound, odd -> upper
    K = 30
    tot = 0
    termd = y  # magnitude, rounded down
    termu = y
    for k in range(K):
        sign = 1 if k % 2 == 0 else -1
        if upper:
            tot += termu if sign > 0 else -termd
        else:
            tot += termd if sign > 0 else -termu
        den = (2 * k + 2) * (2 * k + 3)
        termd = ((termd * y2d) >> P) // den
        termu = -((-(termu * y2u)) >> P)
        termu = -((-termu) // den)
    # K=30 terms: last added term k=29 is negative -> partial sum is a lower bound;
    # for an upper bound add the next (positive) term
    if upper:
        tot += termu
    return tot


SINC = {}


def abssin_pi(x):
    """interval for |sin(pi x)|, x rational."""
    x = F(x)
    r = x - (x.numerator // x.denominator)
    t = min(r, 1 - r)
    if t == 0:
        return I(0, 0)
    if t == F(1, 2):
        return I(ONE, ONE)
    key = t
    if key in SINC:
        return SINC[key]
    y = PI * I.q(t)
    hi = min(ONE, sin_fp(min(y.hi, fl(F(16, 10))), True))
    lo = max(0, sin_fp(y.lo, False))
    v = I(lo, hi)
    SINC[key] = v
    return v


# ---------- logs ----------
def ln_rat(q):
    """interval for ln(q), q rational > 0, via binary exponent and atanh series."""
    q = F(q)
    e = q.numerator.bit_length() - q.denominator.bit_length()
    r = q / F(2) ** e
    while r >= 2:
        r /= 2
        e += 1
    while r < 1:
        r *= 2
        e -= 1
    z = (r - 1) / (r + 1)
    zi = I.q(z)
    z2 = zi * zi
    s = I(0, 0)
    p = zi
    K = 60
    for k in range(K):
        s = s + p / (2 * k + 1)
        p = p * z2
    # remainder <= p/((2K+1)(1-z^2))
    rem = p / (I.q(2 * K + 1) * (1 - z2))
    s = s + I(0, rem.hi)
    return 2 * s, e


LN2 = None


def log2_rat(q):
    global LN2
    if LN2 is None:
        s, e = ln_rat(F(3, 2))  # ln(3/2) with e=0 ... compute ln2 = 2 atanh(1/3)
        zi = I.q(F(1, 3))
        z2 = zi * zi
        acc = I(0, 0)
        p = zi
        for k in range(80):
            acc = acc + p / (2 * k + 1)
            p = p * z2
        rem = p / (I.q(161) * (1 - z2))
        LN2 = 2 * (acc + I(0, rem.hi))
    s, e = ln_rat(q)
    return s / LN2 + e


# ---------- the ledger ----------
def row(g, d, M=16_000_000, caps=False, Nx=4096, verbose=True):
    M = F(M)
    a = F(1, 2) - 1 / M
    w = F(76, 1000) * g
    h = F(23999, 1000000) * g
    assert h <= w and w + h < g * (F(1, 10) - 5 / M) and w + h < 1
    T0 = M / 20 - 3
    Z0 = M / d
    assert 2 * 64 * 64 < Z0
    Y0 = 2 * a / 3
    Y = 1 / (2 * PI2 * I.q(a * a))
    # x_j, j = 1..Nx
    x = [I.q(w)]
    for j in range(1, Nx + 1):
        x.append(abssin_pi(w * j) * abssin_pi(h * j) / (PI2 * I.q(h * j * j)))
    sq = [I(0, 0)] + [I.q(j).sqrt() for j in range(1, Nx + 1)]
    yv = [I.q(Y0)] + [Y / (j * j) for j in range(1, Nx + 1)]
    Cx = 1 / (PI2 * I.q(h))  # envelope x_j <= Cx / j^2
    # u, H with tails beyond Nx
    u_fin = 2 * sum((x[j] for j in range(1, Nx + 1)), I(0, 0))
    H_fin = 2 * sum((x[j] * sq[j] for j in range(1, Nx + 1)), I(0, 0))
    u = u_fin + I(0, (2 * Cx / Nx).hi)
    H = H_fin + I(0, (4 * Cx / I.q(Nx).sqrt()).hi)
    # K = 2Y zeta(3/2): partial to Nx, tail in [2/sqrt(Nx+1), 2/sqrt(Nx)]
    z32 = sum((1 / (sq[i] * i) for i in range(1, Nx + 1)), I(0, 0))
    z32 = z32 + I((2 / I.q(Nx + 1).sqrt()).lo, (2 / I.q(Nx).sqrt()).hi)
    K = 2 * Y * z32
    v = 1 - I.q(Y0)
    # Lemma C constants (S, b0 rounded consistently: use exact intervals; s = S - b0)
    S = I.q(Z0).sqrt() / T0
    b0 = 1 / (4 * I.q(T0).sqrt())
    s = S - b0
    assert s.lo > 0
    main = w * a * a / g
    lossI = w * (I.q(Y0 - a * a / g) * I.q((M / (600 * T0)) ** 2)
                 + 2 * g ** 3 / (3 * PI2 * PI2 * I.q(a * a) * 64 ** 3))
    base = S * (w + u - w * Y0)
    # axis: both axes, both signs
    ax = I(0, 0)
    for j in range(1, Nx + 1):
        al = I.q(F(j) / Z0).sqrt()
        ax = ax + 2 * (al - s).pos() * (x[j] * Y0 + yv[j] * w)
    axtail = 4 * (Y0 * Cx + w * Y) / (64 * I.q(Z0).sqrt())  # sum_{j>4096} j^-3/2 <= 2/64
    axis = ax + I(0, axtail.hi)
    # ---- joint (§§2-3) ----
    sqZ0 = I.q(Z0).sqrt()
    log2Z0 = log2_rat(Z0)
    pairs = []
    lowsum = I(0, 0)
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) > 1:
                continue
            KP = min(64 // L, 64 // N)
            cP = I.q(F(L * L + N * N) / Z0).root(4)
            Bp = I(0, 0)
            Ep = I(0, 0)
            for k in range(1, KP + 1):
                f = 2 * x[k * N] * yv[k * L]
                Bp = Bp + f * (sq[k] / sqZ0 - s).pos()
                Ep = Ep + f * (sq[k] * cP - s).pos()
            UP = (log2Z0 + log2_rat(L * L + N * N)) / 2
            # slope: hi = (E_hi - B_lo)/U_lo ; lo = max(0,(E_lo-B_hi)/U_hi)
            Chi = max(0, (Ep.hi - Bp.lo) * ONE // UP.lo + 1)
            Clo = max(0, (Ep.lo - Bp.hi) * ONE // UP.hi)
            pairs.append((L, N, Clo, Chi))
            lowsum = lowsum + 2 * Bp
    # prime powers q <= 8192, p != 5
    lim = 8192
    sieve = bytearray([1]) * (lim + 1)
    sieve[0] = sieve[1] = 0
    for p in range(2, isqrt(lim) + 1):
        if sieve[p]:
            sieve[p * p::p] = bytearray(len(sieve[p * p::p]))
    Cmax_hi = max(c[3] for c in pairs)
    Cmax_lo = max(c[2] for c in pairs)
    peaks = []  # (Hq_lo, Hq_hi, p)
    for p in range(2, lim + 1):
        if not sieve[p] or p == 5:
            continue
        q = p
        while q <= lim:
            shi = [0] * q
            slo = [0] * q
            invs = [0] + [pow(N, -1, q) if N % p else 0 for N in range(1, 65)]
            for (L, N, clo, chi) in pairs:
                if L % p == 0 or N % p == 0:
                    continue
                c = (-L * invs[N]) % q  # class of n=+N: L + N u = 0
                shi[c] += chi
                slo[c] += clo
                c2 = (L * invs[N]) % q  # class of n=-N
                shi[c2] += chi
                slo[c2] += clo
            peaks.append((max(slo), max(shi), p))
            q *= p
    lg = {}
    for (_, _, p) in peaks:
        if p not in lg:
            lg[p] = log2_rat(p)

    def bill(theta, use_hi):
        tot = theta * (log2Z0.hi if use_hi else log2Z0.lo)
        for (hlo, hhi, p) in peaks:
            hq = hhi if use_hi else hlo
            if hq > theta:
                tot += (hq - theta) * (lg[p].hi if use_hi else lg[p].lo)
        return tot  # scaled by ONE^2

    cand_hi = [Cmax_hi] + [pk[1] for pk in peaks if pk[1] > Cmax_hi]
    cand_lo = [Cmax_lo] + [pk[0] for pk in peaks if pk[0] > Cmax_lo]
    jhi = min(bill(t, True) for t in cand_hi)
    jlo = min(bill(t, False) for t in cand_lo)
    best_theta = min(cand_hi, key=lambda t: bill(t, True))
    joint = lowsum + I(jlo >> P, -((-jhi) >> P))
    nexc = sum(1 for pk in peaks if pk[1] > best_theta)
    # ---- tail (§4) ----
    A = (1 / I.q(Z0)).root(4)
    sxq = [x[j] * sq[j] for j in range(Nx + 1)]
    syq = [yv[j] * sq[j] for j in range(Nx + 1)]
    uprime = 2 * sum((x[j] for j in range(65, Nx + 1)), I(0, 0)) + I(0, (2 * Cx / Nx).hi)
    vprime_hi = (2 * Y / 64).hi  # sum_{|i|>64} Y/i^2 < 2Y/64

    def side(wt, swt, C, moment, other, mass_hi, mass_lo):
        best = None
        for B in (32, 64):
            assert (Nx - 64) % B == 0
            Ulo = Uhi = Vlo = Vhi = 0
            for j0 in range(64, Nx, B):
                blk = range(j0 + 1, j0 + B + 1)
                Uhi += max(wt[j].hi for j in blk); Ulo += max(wt[j].lo for j in blk)
                Vhi += max(swt[j].hi for j in blk); Vlo += max(swt[j].lo for j in blk)
            Ut = (C * (1 + F(Nx, B)) / (Nx * Nx)).hi
            Vt = (C * (1 + F(2 * Nx, B)) / (Nx * 64)).hi
            U = I(2 * Ulo, 2 * (Uhi + Ut))
            V = I(2 * Vlo, 2 * (Vhi + Vt))
            rk = I.q(F(B ** 3) / (4 * Z0 * Z0)).root(6)
            c = 2 * A * (U * moment + V * other) + rk * I(mass_lo, mass_hi) * other
            if best is None or c.hi < best.hi:
                best = c
        return best

    tx = side(x, sxq, Cx, K, v, uprime.hi, uprime.lo)
    vprime_lo = (2 * sum((yv[j] for j in range(65, Nx + 1)), I(0, 0))).lo
    ty = side(yv, syq, Y, H, u, vprime_hi, vprime_lo)
    tail = tx + ty
    mu = main - lossI - base - axis - tail - joint
    out = dict(g=g, d=d, main=I.q(main), loss=lossI, base=base, axis=axis, tail=tail, joint=joint, mu=mu,
               nexc=nexc, theta=best_theta / ONE, Cmax=Cmax_hi / ONE)
    if verbose:
        ppm = lambda t: '[%.1f, %.1f]' % (t.lo / ONE * 1e6, t.hi / ONE * 1e6)
        print('g=%d d=%d M=%s' % (g, d, M), ' '.join('%s=%s' % (k, ppm(out[k])) for k in
              ['main', 'loss', 'base', 'axis', 'tail', 'joint', 'mu']), 'theta=%.6f Cmax=%.6f nexc=%d' %
              (out['theta'], out['Cmax'], nexc), flush=True)
    if caps:
        mul = mu.lo if caps is True else fl(caps)
        out['caps'] = capfind(g, d, M, x, yv, sq, mul, Z0, w, h, Y, Cx)
    return out


SQI = [0] + [I.q(k).sqrt().hi for k in range(1, 65)]
RINV = [0] + [(1 / I.q(r).sqrt()).hi for r in range(1, 20001)]


def capfind(g, d, M, x, yv, sq, mulo, Z0, w, h, Y, Cx):
    """For each primitive (L,N), the largest r < 1/c_P^2 with RHS(4) upper bound >= mu_lo."""
    assert mulo > 0
    mu = I(mulo, mulo)
    # exclusion of L or N above 64: RHS <= sum_k 2 x y sqrt(k) <= 2 w Y zeta(3/2)/L^2 and
    # <= 2 Cx Y zeta(7/2)/N^2 ; zeta(3/2) <= 3, zeta(7/2) <= 7/5
    e1 = 2 * w * Y * 3
    e2 = 2 * Cx * Y * F(7, 5)
    assert (mu * 65 * 65).lo > e1.hi and (mu * 65 * 65).lo > e2.hi
    caps = {}
    Kmax = 64
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) > 1:
                continue
            if (mu * L * L).lo > e1.hi or (mu * N * N).lo > e2.hi:
                continue
            KP = min(64 // L, 64 // N)
            cP = I.q(F(L * L + N * N) / Z0).root(4)
            rmax_excl = 1 / (cP * cP)  # r < this
            rtop = rmax_excl.hi // ONE + 1
            fk = []
            for k in range(1, Kmax + 1):
                xn = x[k * N] if k * N < len(x) else Cx / (k * k * N * N)
                yl = yv[k * L] if k * L < len(yv) else Y / (k * k * L * L)
                fk.append(2 * xn * yl)
            # tail k > 64: x <= Cx/(kN)^2, y <= Y/(kL)^2, sqrt(gcd/r) <= 1 : sum k^-4 over k>64 <= 1/(3*64^3)
            tl = (2 * Cx * Y / (N * N * L * L) / (3 * 64 ** 3)).hi
            found = 0
            fkh = [t.hi for t in fk]
            sub = [((sq[k] * cP).lo if k <= KP else 0) for k in range(1, Kmax + 1)]
            for r in range(int(rtop), 0, -1):
                if r * ONE >= rmax_excl.hi:
                    continue  # certainly not r < 1/c_P^2
                rr = RINV[r]
                tot = tl
                for k in range(1, Kmax + 1):
                    gk = gcd(k, r)
                    sg = -((-(SQI[gk] * rr)) >> P)  # upper bound of sqrt(gcd/r)
                    t = sg - sub[k - 1]
                    if t > 0:
                        tot += -((-(fkh[k - 1] * t)) >> P)
                if tot >= mulo:
                    found = r
                    break
            if found:
                caps[(L, N)] = found
    return caps


ROWS = [(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)]

if __name__ == '__main__':
    M = int(sys.argv[1]) if len(sys.argv) > 1 else 16_000_000
    mode = sys.argv[2] if len(sys.argv) > 2 else 'full'
    rows = ROWS
    if len(sys.argv) > 3:
        rows = [tuple(map(int, sys.argv[3].split(',')))]
    THEIRS = {(3, 3): 4778, (4, 4): 4549, (4, 8): 2886, (7, 7): 4992, (8, 8): 5001, (9, 9): 5924, (9, 27): 2009}
    for g, d in rows:
        cp = (mode == 'full') or (F(THEIRS[g, d], 10**6) if mode == 'theirs' else False)
        o = row(g, d, M, caps=cp)
        if 'caps' in o:
            c = o['caps']
            print('  caps', dict(sorted(c.items())), 'maxL', max(k[0] for k in c), 'maxN', max(k[1] for k in c),
                  'maxr', max(c.values()), flush=True)
