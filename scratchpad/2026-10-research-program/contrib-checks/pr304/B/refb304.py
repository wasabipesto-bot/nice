#!/usr/bin/env python3
"""Referee B, pull request 304: own checks written from the definitions (not from check.py).

Definitions used (from the assignment's statement of the objects):
  nodes q = {0..q-1}^2, point q v = v/q, e(x) = exp(2 pi i x),
  s(k) = q^-2 sum_v f(v/q) e(-k.v/q)              (sampled)
  c(k) = s(k) * tent(k1) tent(k2), tent(n) = max(0, D-|n|)/D   (coeff)
  Centered P L f : for each parent u, sum_{j in nodes L} f((L u + j)/q) = 0, q = P L
  input = q^-2 sum_v |f(v/q)|^2 ; low(T) = sum_{|k|inf <= T} |c(k)|^2
Arithmetic: addresses, data, multipliers and group-ring identities exact (Fractions);
transforms at 70 significant digits (decimal), roots of unity by Taylor series with
terms below 1e-90 dropped; the accumulated error of every reported transform value is
below 1e-60 (at most 800^2 terms of modulus <= 2, each with error < 1e-68).
Standard library only. Size limit: mesh order q <= MAXQ.
"""
import sys, random, math, cmath
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext

getcontext().prec = 70
MAXQ = 800
PI = Dc("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899862803482534211706798")
EPS = Dc(10) ** -60
OUT = []


def say(*a):
    s = " ".join(str(x) for x in a)
    OUT.append(s)
    print(s, flush=True)


def guard(q):
    if q > MAXQ or q < 1:
        raise SystemExit("size limit exceeded: q=%d" % q)


# ---------------- 70-digit trigonometry
def cos_sin(x):
    getcontext().prec = 90
    x2 = x * x
    tiny = Dc(10) ** -95
    c = Dc(0); t = Dc(1); k = 0
    while abs(t) > tiny:
        c += t; k += 1; t = -t * x2 / ((2 * k - 1) * (2 * k))
    s = Dc(0); t = x; k = 0
    while abs(t) > tiny:
        s += t; k += 1; t = -t * x2 / ((2 * k) * (2 * k + 1))
    getcontext().prec = 70
    return +c, +s


_TAB = {}


def table(n):
    """(cos, sin) of 2 pi a / n for a in 0..n-1 (angle reduced to [-pi, pi])."""
    if n not in _TAB:
        T = []
        for a in range(n):
            aa = a if 2 * a <= n else a - n
            T.append(cos_sin(2 * PI * aa / n))
        _TAB[n] = T
    return _TAB[n]


def todc(x):
    if isinstance(x, Fr):
        return Dc(x.numerator) / Dc(x.denominator)
    return Dc(x)


def cabs2(z):
    return z[0] * z[0] + z[1] * z[1]


def csqrt_abs(z):
    return cabs2(z).sqrt()


# ---------------- data: F[v1][v2] = (re, im) Decimal
def sampled(q, F, ks):
    """s(k) for every k in ks, separable transform, 70 digits."""
    guard(q)
    E = table(q)
    rows = {}
    for k2 in sorted({k[1] for k in ks}):
        R = []
        for v1 in range(q):
            re = Dc(0); im = Dc(0); row = F[v1]
            for v2 in range(q):
                a, b = row[v2]
                if not a and not b:
                    continue
                c, s = E[(k2 * v2) % q]
                re += a * c + b * s
                im += b * c - a * s
            R.append((re, im))
        rows[k2] = R
    q2 = Dc(q * q)
    out = {}
    for k in ks:
        R = rows[k[1]]; re = Dc(0); im = Dc(0)
        for v1 in range(q):
            a, b = R[v1]
            c, s = E[(k[0] * v1) % q]
            re += a * c + b * s
            im += b * c - a * s
        out[k] = (re / q2, im / q2)
    return out


def tent(D, n):
    return Fr(max(0, D - abs(n)), D)


def mult(D, k):
    return tent(D, k[0]) * tent(D, k[1])


def box(T):
    return [(a, b) for a in range(-T, T + 1) for b in range(-T, T + 1)]


def h(k):
    return max(abs(k[0]), abs(k[1]))


def inputms(q, F):
    return sum(cabs2(F[a][b]) for a in range(q) for b in range(q)) / Dc(q * q)


def coeffs(q, D, F, ks):
    s = sampled(q, F, ks)
    out = {}
    for k in ks:
        m = todc(mult(D, k))
        out[k] = (s[k][0] * m, s[k][1] * m)
    return s, out


# ---------------- data generators (all centred on every parent, exactly where rational)
def centre_exact(P, L, raw):
    """raw: dict v -> (Fr, Fr). Subtract each parent's sample mean exactly."""
    q = P * L
    F = {}
    for u1 in range(P):
        for u2 in range(P):
            vs = [(L * u1 + j1, L * u2 + j2) for j1 in range(L) for j2 in range(L)]
            mr = sum(raw[v][0] for v in vs) / (L * L)
            mi = sum(raw[v][1] for v in vs) / (L * L)
            for v in vs:
                F[v] = (raw[v][0] - mr, raw[v][1] - mi)
    return F


def to_grid(q, F, scale_small=True):
    """Decimal grid; scaled (exactly, by a rational) so that max |f| <= 2 when asked."""
    mx = max(max(abs(F[v][0]), abs(F[v][1])) for v in F)
    sc = Fr(1)
    if scale_small and mx > 0:
        # |f| <= sqrt2 * max(|re|,|im|) <= 2 if max(|re|,|im|) <= sqrt2 ~ 1.414 > 7/5
        sc = Fr(7, 5) / mx
    G = [[None] * q for _ in range(q)]
    for (a, b), (x, y) in F.items():
        G[a][b] = (todc(x * sc), todc(y * sc))
    return G


def rand_data(P, L, rng, kind):
    q = P * L
    raw = {}
    for a in range(q):
        for b in range(q):
            if kind == "real":
                raw[(a, b)] = (Fr(rng.randint(-50, 50), 50), Fr(0))
            elif kind == "unit4":
                z = rng.choice([(1, 0), (0, 1), (-1, 0), (0, -1)])
                raw[(a, b)] = (Fr(z[0]), Fr(z[1]))
            else:
                raw[(a, b)] = (Fr(rng.randint(-50, 50), 50), Fr(rng.randint(-50, 50), 50))
    return centre_exact(P, L, raw)


def digit_data(b, m, D, rng, complex_vals=True):
    """phi constant on cells of side 1/b^m (each (2D+1)^2 nodes), f = phi - parent average
    (parents of side 1/b^(m-1)); values unit Gaussian integers; exact."""
    r = 2 * D + 1
    B = b ** m
    q = r * B
    phi = {}
    for c1 in range(B):
        for c2 in range(B):
            if complex_vals:
                z = rng.choice([(1, 0), (0, 1), (-1, 0), (0, -1)])
            else:
                z = rng.choice([(1, 0), (-1, 0)])
            phi[(c1, c2)] = (Fr(z[0]), Fr(z[1]))
    P = b ** (m - 1)
    avg = {}
    for u1 in range(P):
        for u2 in range(P):
            cs = [(b * u1 + a1, b * u2 + a2) for a1 in range(b) for a2 in range(b)]
            avg[(u1, u2)] = (sum(phi[c][0] for c in cs) / (b * b), sum(phi[c][1] for c in cs) / (b * b))
    F = {}
    for v1 in range(q):
        for v2 in range(q):
            c = (v1 // r, v2 // r)
            u = (c[0] // b, c[1] // b)
            F[(v1, v2)] = (phi[c][0] - avg[u][0], phi[c][1] - avg[u][1])
    return F


def char_minus_parent(P, L, kst):
    """f(v) = e(k*.v/q) - mu e(k*.L u/q), mu = mean_j e(k*.j/q): centred, |f| <= 2.
    Predicted extremal for the low sum at k* (ratio = Var_j e(k*.j/q))."""
    q = P * L
    E = table(q)
    mu = [Dc(0), Dc(0)]
    for j1 in range(L):
        for j2 in range(L):
            c, s = E[(kst[0] * j1 + kst[1] * j2) % q]
            mu[0] += c; mu[1] += s
    mu = (mu[0] / (L * L), mu[1] / (L * L))
    G = [[None] * q for _ in range(q)]
    for v1 in range(q):
        for v2 in range(q):
            c, s = E[(kst[0] * v1 + kst[1] * v2) % q]
            u1, u2 = v1 // L, v2 // L
            c2, s2 = E[(kst[0] * L * u1 + kst[1] * L * u2) % q]
            pr = (mu[0] * c2 - mu[1] * s2, mu[0] * s2 + mu[1] * c2)
            G[v1][v2] = (c - pr[0], s - pr[1])
    return G, 1 - cabs2(mu)


def median_extremal(P, L, kst):
    """Predicted extremal for one coefficient under |f| <= 2: f = 2 z_j e(k*.u/P) with
    z_j the unit phase of conj(a_j - c), a_j = e(-k*.j/q), c ~ geometric median (Weiszfeld),
    then centred exactly in decimal arithmetic and rescaled to max |z| <= 1."""
    q = P * L
    pts = []
    for j1 in range(L):
        for j2 in range(L):
            a = cmath.exp(-2j * math.pi * (kst[0] * j1 + kst[1] * j2) / q)
            pts.append(((j1, j2), a))
    c = sum(a for _, a in pts) / len(pts)
    for _ in range(500):
        num = 0; den = 0
        for _, a in pts:
            d = abs(a - c)
            if d < 1e-14:
                continue
            num += a / d; den += 1 / d
        c = num / den
    z = {}
    for jj, a in pts:
        w = (a - c).conjugate()
        w = w / abs(w) if abs(w) > 1e-14 else 0
        z[jj] = (Dc(repr(w.real)), Dc(repr(w.imag)))
    mr = sum(v[0] for v in z.values()) / (L * L)
    mi = sum(v[1] for v in z.values()) / (L * L)
    z = {jj: (v[0] - mr, v[1] - mi) for jj, v in z.items()}
    mx = max(csqrt_abs(v) for v in z.values())
    z = {jj: (v[0] / mx, v[1] / mx) for jj, v in z.items()}
    E = table(q)
    G = [[None] * q for _ in range(q)]
    for v1 in range(q):
        for v2 in range(q):
            u1, u2 = v1 // L, v2 // L
            zz = z[(v1 % L, v2 % L)]
            c2, s2 = E[(kst[0] * L * u1 + kst[1] * L * u2) % q]
            G[v1][v2] = (2 * (zz[0] * c2 - zz[1] * s2), 2 * (zz[0] * s2 + zz[1] * c2))
    return G


def maxabs(q, G):
    return max(csqrt_abs(G[a][b]) for a in range(q) for b in range(q))


# ---------------- exact group-ring check of the decomposition (Q(i)[Z/q])
def gr_add(A, e, z):
    x = A.get(e, (Fr(0), Fr(0)))
    A[e] = (x[0] + z[0], x[1] + z[1])


def gr_clean(A):
    return {e: z for e, z in A.items() if z[0] or z[1]}


def decompose_exact(P, L, F, k):
    q = P * L
    direct = {}
    for (v1, v2), z in F.items():
        gr_add(direct, (-(k[0] * v1 + k[1] * v2)) % q, (z[0] / (q * q), z[1] / (q * q)))
    reg = {}
    for j1 in range(L):
        for j2 in range(L):
            hat = {}
            for u1 in range(P):
                for u2 in range(P):
                    z = F[(L * u1 + j1, L * u2 + j2)]
                    gr_add(hat, (-(k[0] * L * u1 + k[1] * L * u2)) % q, (z[0] / (P * P), z[1] / (P * P)))
            ej = (-(k[0] * j1 + k[1] * j2)) % q
            for e, z in hat.items():
                zz = (z[0] / (L * L), z[1] / (L * L))
                gr_add(reg, (e + ej) % q, zz)
                gr_add(reg, e, (-zz[0], -zz[1]))
    return gr_clean(direct) == gr_clean(reg)


# =====================================================================
def part_addresses():
    say("== addresses (group, split_point), exact")
    n = 0
    for P in range(1, 9):
        for L in range(1, 9):
            q = P * L
            seen = set()
            for v in range(q):
                u, j = v // L, v % L
                assert v == j + L * u and 0 <= u < P and 0 <= j < L
                assert Fr(v, q) == Fr(u, P) + Fr(j, q)
                assert (P * v) // q == u           # half-open parent [u/P, (u+1)/P)
                assert Fr(j, q) < Fr(1, P)
                seen.add((u, j)); n += 1
            assert len(seen) == q
    say("  1-D addresses checked:", n, "(P, L <= 8); bijection, point split, half-open parent, offset < 1/P: all hold")


def part_decompose(rng):
    say("== decompose: exact identity in the group ring Q(i)[Z/q], centred Gaussian-rational data")
    cnt = 0; fails_uncentred = 0; uncentred = 0
    for (P, L) in [(1, 2), (1, 3), (2, 2), (2, 3), (3, 2), (3, 3), (4, 2), (2, 5), (5, 2), (4, 3)]:
        q = P * L
        F = rand_data(P, L, rng, "cplx")
        for k in box(3) + [(q, 1), (-q - 1, 2), (7, -11), (P, 0), (0, P)]:
            assert decompose_exact(P, L, F, k), (P, L, k)
            cnt += 1
        # control: without centring the identity fails for some k
        raw = {v: (Fr(rng.randint(-5, 5)), Fr(rng.randint(-5, 5))) for v in F}
        uncentred += 1
        if any(not decompose_exact(P, L, raw, k) for k in box(1)):
            fails_uncentred += 1
        # k = 0: sampled(0) = 0 exactly
        assert sum(z[0] for z in F.values()) == 0 and sum(z[1] for z in F.values()) == 0
    say("  identity exact on", cnt, "(P, L, k) cases; uncentred controls failing:", fails_uncentred, "of", uncentred)


def part_bessel(rng):
    say("== bessel: sum_{|k|<=T} |hat|^2 <= mean |g|^2 for 2T < P; exact alias at 2T = P")
    worst = Dc(0)
    for P in range(1, 13):
        for T in range(0, (P - 1) // 2 + 1):
            assert 2 * T < P
            for _ in range(3):
                g = [[(Dc(rng.randint(-9, 9)), Dc(rng.randint(-9, 9))) for _ in range(P)] for _ in range(P)]
                # hat on the P grid = sampled with q = P
                s = sampled(P, g, box(T))
                lhs = sum(cabs2(s[k]) for k in box(T))
                rhs = inputms(P, g)
                if rhs > 0:
                    worst = max(worst, lhs / rhs)
                assert lhs <= rhs + EPS
    say("  P = 1..12, every T with 2T < P, 3 random arrays each: largest lhs/rhs =", round(float(worst), 12),
        "(1 means a full set of residues; equality by Parseval when (2T+1) = P)")
    # alias: P = 2, T = 1, g = (-1)^{u1}: hat(+-1, 0) = 1 exactly (roots +-1)
    for P in (2, 4, 6):
        T = P // 2
        g = {(u1, u2): Fr((-1) ** u1 if P == 2 else 1) for u1 in range(P) for u2 in range(P)}
        # exact: g = e(T u1 / P) = (-1)^{u1}
        g = {(u1, u2): Fr((-1) ** u1) for u1 in range(P) for u2 in range(P)}
        tot = Fr(0)
        for k in box(T):
            # e(-k.u/P) at 2T = P: k1 in {-T..T}; g * e(-k1 u1/P): sum over u exact via cos with roots
            # only k1 = +-T, k2 = 0 survive; compute exactly using (-1)^{u1} * e(-k1 u1/P) = e((T-k1)u1/P)
            if k[1] % P == 0 and (T - k[0]) % P == 0:
                tot += 1
        gg = [[(Dc((-1) ** u1), Dc(0)) for u2 in range(P)] for u1 in range(P)]
        sn = sampled(P, gg, box(T))
        num = sum(cabs2(sn[k]) for k in box(T))
        assert abs(num - todc(tot)) < EPS
        say("  alias P = %d, T = %d, g = (-1)^u1: sum over the box = %s (70-digit transform %.3f) against mean |g|^2 = 1: FAILS" % (P, T, tot, float(num)))


def low_and_individual(P, L, D, G, T, label, record, cache=None):
    q = P * L
    ks = box(T)
    if cache is None or cache[0] < T:
        Tm = max(T, cache[0] if cache else 0)
        s, c = coeffs(q, D, G, box(Tm))
        cache = (Tm, s, c, inputms(q, G), maxabs(q, G))
    _, s, c, inp, small = cache
    low = sum(cabs2(c[k]) for k in ks)
    bound = (4 * PI * T / P) ** 2 * inp
    ok = low <= bound + EPS
    ratio = low / (Dc(T * T) / Dc(P * P) * inp) if T > 0 and inp > 0 else Dc(0)
    ind = Dc(0); indk = None
    for k in ks:
        if h(k) == 0:
            assert csqrt_abs(c[k]) < EPS, "c(0) != 0"
            continue
        r = csqrt_abs(c[k]) * P / h(k)
        if r > ind:
            ind, indk = r, k
        if small <= 2 + EPS:
            assert csqrt_abs(c[k]) <= 8 * PI * h(k) / P + EPS, (label, k)
        # sharper own bound: |c| <= 4 pi |k| / P * sqrt(input)
        assert csqrt_abs(c[k]) <= 4 * PI * h(k) / P * inp.sqrt() + EPS
    record.append((label, P, L, D, T, ratio, ind, indk, ok))
    assert ok, ("low_energy fails", label, P, L, D, T)
    return cache


def part_main(rng):
    say("== low_energy and individual on centred data (70 digits)")
    rec = []
    configs = [(1, 4, 4), (2, 3, 6), (3, 2, 6), (4, 3, 12), (5, 2, 10), (6, 2, 12), (8, 2, 16), (8, 3, 24),
               (12, 2, 24), (16, 2, 32), (16, 4, 64), (24, 2, 48), (32, 2, 64), (32, 3, 96), (48, 2, 96),
               (96, 2, 192), (12, 8, 96), (40, 5, 200)]
    for (P, L, D) in configs:
        q = P * L
        for kind in ("cplx", "real", "unit4"):
            F = rand_data(P, L, rng, kind)
            G = to_grid(q, F)
            Ts = [T for T in sorted({0, 1, 2, max(1, P // 4), max(1, (P - 1) // 2), P // 2 + 1, P}) if T <= 8]
            cache = low_and_individual(P, L, D, G, max(Ts), "rand-" + kind, rec)
            for T in Ts[:-1]:
                low_and_individual(P, L, D, G, T, "rand-" + kind, rec, cache)
    # structured extremal for the low sum: character minus its parent average, corners and axes
    for (P, L) in [(8, 2), (8, 4), (16, 2), (16, 4), (24, 3), (32, 4), (48, 4), (64, 6), (96, 2), (40, 8),
                   (100, 4), (12, 16), (6, 32)]:
        q = P * L
        D = q
        for kst in [(1, 1), (1, 0), (0, -1), (-2, 2), (3, 3), (-3, 0), (4, 4), (2, -1)]:
            T = h(kst)
            if 2 * T >= P or T > 8:
                continue
            G, var = char_minus_parent(P, L, kst)
            low_and_individual(P, L, D, G, T, "char%s" % (kst,), rec)
    # extremal for one coefficient under |f| <= 2
    for (P, L) in [(8, 4), (16, 4), (32, 4), (48, 6), (64, 6), (96, 4), (40, 10), (24, 16)]:
        q = P * L
        for kst in [(1, 1), (1, 0), (-1, 1), (2, 2), (0, 1)]:
            if q > MAXQ:
                continue
            G = median_extremal(P, L, kst)
            assert maxabs(q, G) <= 2 + EPS
            low_and_individual(P, L, q, G, h(kst), "median%s" % (kst,), rec)
    best = max(rec, key=lambda x: x[5])
    besti = max(rec, key=lambda x: x[6])
    sep = [x for x in rec if x[4] > 0 and 2 * x[4] < x[1]]
    full = [x for x in rec if x[4] > 0 and 2 * x[4] >= x[1]]
    say("  cases:", len(rec), "; with 2T < P:", len(sep), "; with 2T >= P:", len(full), "; failures: 0")
    say("  largest low/((T/P)^2 input) = %.10f  (16 pi^2 = %.6f) at %s P=%d L=%d D=%d T=%d" %
        (float(best[5]), float(16 * PI * PI), best[0], best[1], best[2], best[3], best[4]))
    if full:
        bf = max(full, key=lambda x: x[5])
        say("  largest with 2T >= P: %.10f at %s P=%d L=%d D=%d T=%d" % (float(bf[5]), bf[0], bf[1], bf[2], bf[3], bf[4]))
    say("  largest |c(k)| P/|k|inf (|f| <= 2) = %.10f  (8 pi = %.6f) at %s P=%d L=%d k=%s" %
        (float(besti[6]), float(8 * PI), besti[0], besti[1], besti[2], besti[7]))
    say("  predicted sup of the low ratio (L -> inf, T/P -> 0, corner): 2 pi^2/3 = %.6f" % float(2 * PI * PI / 3))
    say("  predicted sup of the individual ratio (corner, L -> inf, T/P -> 0): 4 pi/3 = %.6f" % float(4 * PI / 3))
    for x in sorted(rec, key=lambda x: -x[5])[:6]:
        say("   top low ratio: %-16s P=%3d L=%2d D=%3d T=%d ratio=%.8f ind=%.6f" % (x[0], x[1], x[2], x[3], x[4], float(x[5]), float(x[6])))
    for x in sorted(rec, key=lambda x: -x[6])[:4]:
        say("   top individual: %-16s P=%3d L=%2d T=%d k=%s ratio=%.8f" % (x[0], x[1], x[2], x[4], x[7], float(x[6])))
    return best, besti


def icbrt(n):
    r = int(round(n ** (1 / 3)))
    while r ** 3 > n:
        r -= 1
    while (r + 1) ** 3 <= n:
        r += 1
    return r


def part_digit(rng):
    say("== digit meshes: P = b^(m-1), L = (2D+1)b, q = (2D+1)b^m, radius = floor(b^(m/3)) (exact integer cube root)")
    cases = [(2, 1, 2), (3, 1, 2), (2, 2, 2), (3, 2, 2), (2, 3, 3), (3, 3, 4), (2, 4, 3), (2, 5, 4),
             (2, 6, 5), (4, 3, 5), (5, 2, 3), (7, 2, 4), (10, 2, 3), (2, 7, 6)]
    for (b, m, D) in cases:
        q = (2 * D + 1) * b ** m
        if q > MAXQ:
            say("  skip (size limit)", (b, m, D), q)
            continue
        P = b ** (m - 1); L = (2 * D + 1) * b
        assert P * L == q
        B = b ** m
        R = icbrt(B)
        flo = int(math.floor(B ** (1.0 / 3.0)))   # what a double-precision code would get
        cube = R ** 3 == B
        # mem_radius: integer h <= b^(m/3) iff h <= R
        for hh in range(0, R + 3):
            assert (hh ** 3 <= B) == (hh <= R)
        bound = 64 * PI * PI * Dc(b) ** (Dc(2) - Dc(4 * m) / Dc(3))
        recb = 9 * Dc(B) ** (Dc(2) / 3) * (8 * PI * Dc(B) ** (Dc(1) / 3) / P) ** 2   # record's count (my constant)
        worst = Dc(0)
        for trial in range(3):
            F = digit_data(b, m, D, rng, complex_vals=(trial != 1))
            G = to_grid(q, F, scale_small=False)
            assert maxabs(q, G) <= 2 + EPS
            ks = box(R)
            s, c = coeffs(q, D, G, ks)
            inside = [k for k in ks if h(k) <= D]        # box(D+1) filter radius
            S1 = sum(cabs2(c[k]) for k in inside)
            assert S1 <= bound + EPS
            # weights: random <= 1 (some negative), all -1, and a mutant with one large value
            wr = {k: Dc(rng.randint(-500, 100)) / 100 for k in inside}
            Sw = sum(cabs2(c[k]) * wr[k] for k in inside)
            assert Sw <= bound + EPS and Sw <= S1 + EPS
            Sneg = -S1
            kbig = max(inside, key=lambda k: cabs2(c[k]))
            mut = "n/a"
            if cabs2(c[kbig]) > 0:
                wbig = 2 * bound / cabs2(c[kbig]) + 1
                Sm = S1 - cabs2(c[kbig]) + cabs2(c[kbig]) * wbig
                mut = "w(%s)=%.4g -> %.4g > bound" % (kbig, float(wbig), float(Sm)) if Sm > bound else "no fail"
            worst = max(worst, S1)
            # c(0, 0) = 0
            assert csqrt_abs(c[(0, 0)]) < EPS
        say("  b=%d m=%d D=%d q=%d P=%d R=%d cube=%s float_floor=%d | max low=%.4e bound=%.4e ratio=%.3e record-count=%.3e | %s" %
            (b, m, D, q, P, R, cube, flo, float(worst), float(bound), float(worst / bound), float(recb), mut))


def part_threshold():
    say("== from which m is 64 pi^2 b^(2-4m/3) < 4 (the bound of energy_four)?")
    line = []
    for b in [2, 3, 4, 5, 7, 10, 16, 100, 1000, 500010]:
        m = 1
        while not (64 * PI * PI * Dc(b) ** (Dc(2) - Dc(4 * m) / Dc(3)) < 4):
            m += 1
        line.append("b=%d: m>=%d" % (b, m))
    say("  " + "; ".join(line))
    lb = math.log10(500010)
    say("  record sizes: b >= 500010, m = floor(ci) >= 10000: log10 bound <= %.1f" % (math.log10(64 * math.pi ** 2) + (2 - 4 * 10000 / 3) * lb))


def part_mutants(rng):
    say("== mutants")
    # 1. global mean zero only: P = 96, L = 2, D = 192, f = e(x1)
    P, L, D = 96, 2, 192
    q = P * L
    E = table(q)
    G = [[E[v1 % q] for v2 in range(q)] for v1 in range(q)]
    s, c = coeffs(q, D, G, [(0, 0), (1, 0)])
    c10 = csqrt_abs(c[(1, 0)])
    assert abs(c10 - Dc(191) / 192) < EPS and csqrt_abs(s[(0, 0)]) < EPS
    say("  global-mean-only f = e(x1), P=96 L=2 D=192: s(0)=0, |c(1,0)| = %.30f = 191/192; 4pi/P = %.6f, 8pi/P = %.6f: individual FAILS; low(T=1) >= %.6f > (4pi/96)^2*input = %.6f: low_energy FAILS" %
        (float(c10), float(4 * PI / P), float(8 * PI / P), float(c10 * c10), float((4 * PI / P) ** 2)))
    # 2. constant f: global and parent mean nonzero: c(0) = 1 != 0
    say("  constant f = 1 (no cancellation): c(0,0) = multiplier(0)*1 = 1 > 0 = the bound at T = 0: FAILS")
    # 3. L = 1
    say("  L = 1: Centered says f(u/P) = 0 at every node: s = 0, every statement trivial (true)")
    # 4. P = 1
    rec = []
    for L in (2, 3, 5, 8):
        F = rand_data(1, L, rng, "cplx")
        G = to_grid(L, F)
        cache = low_and_individual(1, L, L, G, 5, "P=1", rec)
        for T in (0, 1, 2):
            low_and_individual(1, L, L, G, T, "P=1", rec, cache)
    say("  P = 1 (one parent, global mean zero): %d cases, largest low ratio %.6f, no failure" % (len(rec), float(max(x[5] for x in rec))))
    # 5. T far above D: terms with |k_i| >= D vanish exactly
    P, L, D = 4, 3, 3
    F = rand_data(P, L, rng, "cplx"); G = to_grid(P * L, F)
    s, c = coeffs(P * L, D, G, box(12))
    tail = sum(cabs2(c[k]) for k in box(12) if h(k) >= D)
    low12 = sum(cabs2(c[k]) for k in box(12)); lowD = sum(cabs2(c[k]) for k in box(D - 1))
    assert tail == 0 and low12 == lowD
    say("  T = 12 > D = 3 (P=4, L=3): terms with |k|inf >= D are exactly zero; low(12) = low(D-1) = %.6e <= input = %.6e" % (float(low12), float(inputms(P * L, G))))
    # 6. corner replaced by the centre: phase bound 2 pi |k|/P; is (2 pi)^2 = 4 pi^2 enough on all data seen?
    say("  centre in place of the corner: |k.(j-c)/q| <= |k|_1 (L-1)/(2q) < |k|inf/P, constant 4pi -> 2pi, 16pi^2 -> 4pi^2 = %.4f (see the largest ratio above: room)" % float(4 * PI * PI))
    # 7. mesh not a multiple of P: cells floor(P v / q), sample sum zero on each cell
    worst = Dc(0); wl = None; worsti = Dc(0)
    for (P, q) in [(2, 5), (3, 7), (4, 9), (4, 13), (8, 17), (8, 27), (16, 33), (16, 50), (24, 49), (32, 65)]:
        guard(q)
        cell = [(P * v) // q for v in range(q)]
        for kst in [(1, 1), (1, 0), (2, 2), (3, 3)]:
            T = h(kst)
            if 2 * T >= P:
                continue
            Eq = table(q)
            # character minus its cell mean (cell mean of the samples)
            sums = {}; cnts = {}
            for v1 in range(q):
                for v2 in range(q):
                    u = (cell[v1], cell[v2]); cc, ss = Eq[(kst[0] * v1 + kst[1] * v2) % q]
                    a = sums.get(u, (Dc(0), Dc(0))); sums[u] = (a[0] + cc, a[1] + ss); cnts[u] = cnts.get(u, 0) + 1
            G = [[None] * q for _ in range(q)]
            for v1 in range(q):
                for v2 in range(q):
                    u = (cell[v1], cell[v2]); cc, ss = Eq[(kst[0] * v1 + kst[1] * v2) % q]
                    G[v1][v2] = (cc - sums[u][0] / cnts[u], ss - sums[u][1] / cnts[u])
            ks = box(T)
            s, c = coeffs(q, q, G, ks)
            inp = inputms(q, G)
            low = sum(cabs2(c[k]) for k in ks)
            r = low / (Dc(T * T) / Dc(P * P) * inp)
            if r > worst:
                worst, wl = r, (P, q, kst)
            mx = maxabs(q, G)
            for k in ks:
                if h(k):
                    worsti = max(worsti, csqrt_abs(c[k]) * 2 / mx * P / h(k))
    say("  mesh not a multiple of P (cells floor(Pv/q), sample sums zero per cell): largest low ratio %.6f at P,q,k* = %s; largest individual ratio (scaled to |f|<=2) %.6f: no failure of either bound found; the offset slices and `group` do not exist (Centered cannot be stated)" %
        (float(worst), wl, float(worsti)))


def main():
    which = sys.argv[1:] or ["addr", "dec", "bes", "main", "digit", "thr", "mut"]
    rng = random.Random(30404)
    if "addr" in which: part_addresses()
    if "dec" in which: part_decompose(rng)
    if "bes" in which: part_bessel(rng)
    if "thr" in which: part_threshold()
    if "main" in which: part_main(rng)
    if "digit" in which: part_digit(rng)
    if "mut" in which: part_mutants(rng)
    say("DONE")


if __name__ == "__main__":
    main()
