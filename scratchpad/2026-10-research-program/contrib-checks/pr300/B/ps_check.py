#!/usr/bin/env python3
"""Referee B, pull request 300: own evaluation of the product smoothing from the definitions.

Weights w_j(x) = |sum_{a<D} e(a(x - j/q))|^2/(Dq), j < q; F(z) = sum over the q^2 nodes of
w_{j1}(z1) w_{j2}(z2) f(j1/q, j2/q). Positions, nodes, cells, strips and Far are exact rationals.
Weights and sums in decimal arithmetic at 80 digits (sine by Taylor series, pi by Machin).
Standard library only. Size limits: q <= 600, at most 400 sample points per case.
"""
import sys
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
from math import floor, ceil

getcontext().prec = 80
MAXQ, MAXPTS = 600, 400
EPS = Dm(10) ** -78


def atan_inv(n):
    x = Dm(1) / n
    x2, s, t, k = x * x, x, x, 1
    while True:
        t = -t * x2
        k += 2
        d = t / k
        if abs(d) < EPS:
            return s
        s += d


PI = 16 * atan_inv(5) - 4 * atan_inv(239)


def dec(fr):
    return Dm(fr.numerator) / Dm(fr.denominator)


def sin_series(x):
    x2, t, s, k = x * x, x, x, 1
    while True:
        t = -t * x2 / ((k + 1) * (k + 2))
        k += 2
        if abs(t) < EPS:
            return s
        s += t


SIN2 = {}


def sin2pi(u):
    """sin^2(pi u) for a rational u."""
    u = u - floor(u)
    r = SIN2.get(u)
    if r is None:
        v = min(u, 1 - u)
        r = Dm(0) if v == 0 else sin_series(PI * dec(v)) ** 2
        if len(SIN2) < 2_000_000:
            SIN2[u] = r
    return r


def e2pi(theta):
    """(cos, sin) of 2 pi theta for a rational theta."""
    th = theta - floor(theta)
    if th > Fr(1, 2):
        th -= 1
    x = 2 * PI * dec(th)
    s = sin_series(x)
    c = 1 - 2 * sin2pi(th)
    return (c, s)


def kernelD(D, t):
    """|B_D(t)|^2 / D, closed form."""
    if (t - floor(t)) == 0:
        return Dm(D)
    return sin2pi(D * t) / sin2pi(t) / D


def kernel_sum(D, t):
    """|B_D(t)|^2 / D from the expansion D + 2 sum (D-k)(1 - 2 sin^2(pi k t)): independent check."""
    s = Dm(D)
    for k in range(1, D):
        s += 2 * (D - k) * (1 - 2 * sin2pi(k * t))
    return s / D


WCACHE = {}


def weights(q, D, x):
    assert 0 < q <= MAXQ
    key = (q, D, x)
    w = WCACHE.get(key)
    if w is None:
        w = [kernelD(D, x - Fr(j, q)) / q for j in range(q)]
        if len(WCACHE) < 20000:
            WCACHE[key] = w
    return w


def frac(x):
    return x - floor(x)


def close_to(B, rho, x, strict=False, drop_top=False, drop_zero=False):
    """some integer a with |x - a/B| <= rho (exact)."""
    k = floor(B * x)
    for a in (k - 1, k, k + 1, k + 2):
        if drop_top and a == B:
            continue
        if drop_zero and a == 0:
            continue
        d = abs(x - Fr(a, B))
        if (d < rho) if strict else (d <= rho):
            return True
    return False


def far(rho, x, strict=False):
    fx = frac(x)
    d = min(fx, 1 - fx)
    return d > rho if strict else d >= rho


def cell(B, x):
    return floor(B * x)


def cabs(c):
    return (c[0] * c[0] + c[1] * c[1]).sqrt()


def smooth_direct(q, D, z, fpt):
    """F(z) by the double sum over the q^2 nodes; fpt maps an exact node point to (re, im)."""
    u, v = weights(q, D, z[0]), weights(q, D, z[1])
    re = im = Dm(0)
    for j1 in range(q):
        y1 = Fr(j1, q)
        for j2 in range(q):
            wt = u[j1] * v[j2]
            fr_, fi = fpt((y1, Fr(j2, q)))
            re += wt * fr_
            im += wt * fi
    return (re, im)


def smooth_cells(q, D, B, z, fcell):
    """F(z) grouped by cell index (valid for f depending on the cell of the node only)."""
    u, v = weights(q, D, z[0]), weights(q, D, z[1])
    U, V = [Dm(0)] * B, [Dm(0)] * B
    for j in range(q):
        U[cell(B, Fr(j, q))] += u[j]
        V[cell(B, Fr(j, q))] += v[j]
    re = im = Dm(0)
    for a in range(B):
        for b in range(B):
            fr_, fi = fcell(a, b)
            re += U[a] * V[b] * fr_
            im += U[a] * V[b] * fi
    return (re, im)


# ---------------------------------------------------------------- data
def data_const(a, b):
    return (Dm(1), Dm(1))  # 1 + i, modulus sqrt 2


def data_two(a, b):
    return (Dm(2), Dm(0))


IPOW = [(Dm(2), Dm(0)), (Dm(0), Dm(2)), (Dm(-2), Dm(0)), (Dm(0), Dm(-2))]


def data_ipow(a, b):
    return IPOW[(a + 3 * b + 2 * a * b + 1) % 4]


OSC = {}


def data_osc(a, b):
    r = OSC.get((a, b))
    if r is None:
        c, s = e2pi(Fr(3 * a + 5 * b + a * b, 7) + Fr(1, 11))
        r = OSC[(a, b)] = (2 * c, 2 * s)
    return r


def data_rat(a, b):
    tab = [(Fr(6, 5), Fr(8, 5)), (Fr(-10, 13), Fr(24, 13)), (Fr(2), Fr(0)), (Fr(-16, 17), Fr(-30, 17)),
           (Fr(1, 3), Fr(-1, 2))]
    x, y = tab[(2 * a + 7 * b + a * a * b) % 5]
    return (dec(x), dec(y))


from functools import lru_cache
data_rat = lru_cache(None)(data_rat)
DATA = {"const": data_const, "two": data_two, "ipow": data_ipow, "osc": data_osc, "rat": data_rat}


def flat(fcell, B):
    return lambda p: fcell(cell(B, p[0]), cell(B, p[1]))


def window(xi, N):
    lo, hi = ceil(N * Fr(1, 2) - xi), ceil(N * Fr(3, 4) - xi)
    return list(range(lo, hi))


def curve_points(R, N, xi):
    W = window(xi, N)
    assert len(W) <= MAXPTS
    pts = []
    for j in W:
        t = (j + xi) / N
        pts.append((frac(R * t * t), frac(R * t * t * t)))
    return W, pts


OUT = []


def say(*a):
    s = " ".join(str(x) for x in a)
    OUT.append(s)
    print(s, flush=True)


STATS = {"mass_dev": Dm(0), "kernel_dev": Dm(0), "direct_vs_cells": Dm(0)}
MAX = {}


def track(name, val, where):
    if name not in MAX or val > MAX[name][0]:
        MAX[name] = (val, where)


def error_point(q, D, B, rho, z, fcell, direct=False):
    """Returns |F(z) - f(z)|, strip flag, far masses (exact classification of nodes)."""
    F = smooth_direct(q, D, z, flat(fcell, B)) if direct else smooth_cells(q, D, B, z, fcell)
    fz = fcell(cell(B, z[0]), cell(B, z[1]))
    e = (F[0] - fz[0], F[1] - fz[1])
    (m1, h1, ok1), (m2, h2, ok2) = coord_info(q, D, B, rho, z[0]), coord_info(q, D, B, rho, z[1])
    strip = h1 or h2
    if not strip:
        # every node not far in a coordinate lies in the cell of z in that coordinate (exact)
        assert ok1 and ok2, ("same_floor", z)
    return e, cabs(e), strip, m1, m2, F


CINFO = {}


def coord_info(q, D, B, rho, x):
    key = (q, D, B, rho, x)
    r = CINFO.get(key)
    if r is None:
        u = weights(q, D, x)
        m = sum((u[j] for j in range(q) if far(rho, x - Fr(j, q))), Dm(0))
        hit = close_to(B, rho, x)
        ok = all(cell(B, Fr(j, q)) == cell(B, x) for j in range(q) if not far(rho, x - Fr(j, q)))
        STATS["mass_dev"] = max(STATS["mass_dev"], abs(sum(u, Dm(0)) - 1))
        r = (m, hit, ok)
        if len(CINFO) < 200000:
            CINFO[key] = r
    return r


def part_kernel():
    say("== 1. kernel closed form against the expansion, D <= 9, rational t")
    worst = Dm(0)
    for D in range(1, 10):
        for den in (1, 2, 3, 7, 12, 97, 1000003):
            for num in (0, 1, 2, 5, 11):
                t = Fr(num, den)
                worst = max(worst, abs(kernelD(D, t) - kernel_sum(D, t)))
                t = -Fr(num, den) + Fr(1, 3)
                worst = max(worst, abs(kernelD(D, t) - kernel_sum(D, t)))
    STATS["kernel_dev"] = worst
    say("max |closed form - expansion| =", "%.3e" % worst)


def part_sup_lip():
    say("== 2. sup_bound and lipschitz (direct q^2 sums; adverse data f_j = 2 sgn(W_j(z) - W_j(w)))")
    cases = [(1, 1), (1, 2), (2, 2), (3, 3), (3, 7), (4, 9), (5, 5), (5, 33), (6, 52), (8, 20), (12, 25),
             (16, 33), (24, 49)]
    pts = [Fr(0), Fr(1, 2), Fr(1, 3), Fr(-2, 7), Fr(5, 4), Fr(355, 113), Fr(999, 1000)]
    dz = [(Fr(1, 10 ** 12), Fr(0)), (Fr(0), Fr(-1, 10 ** 9)), (Fr(1, 10 ** 10), Fr(1, 10 ** 10)),
          (Fr(1, 1000), Fr(-1, 700)), (Fr(1, 37), Fr(0)), (Fr(1, 2), Fr(1, 3)), (Fr(1), Fr(0)),
          (Fr(3, 17), Fr(-5, 19))]
    for D, q in cases:
        best = Dm(0)
        for x in pts:
            for y in pts[::2]:
                z = (x, y)
                # sup: constant data 2 gives F = 2 * mass^2; any data: |F| <= 2
                F = smooth_direct(q, D, z, flat(data_osc, 3))
                track("sup |F| (osc data)", cabs(F), (D, q, z))
                for d in dz:
                    w = (x + d[0], y + d[1])
                    u, v = weights(q, D, z[0]), weights(q, D, z[1])
                    u2, v2 = weights(q, D, w[0]), weights(q, D, w[1])
                    s = sum((abs(u[a] * v[b] - u2[a] * v2[b]) for a in range(q) for b in range(q)), Dm(0))
                    l1 = dec(abs(d[0]) + abs(d[1]))
                    r = 2 * s / (D * l1)
                    track("lipschitz ratio 2*sum|dW|/(D|dz|_1) (adverse data) vs 8pi", r, (D, q, z, d))
                    if 2 * s > 8 * PI * D * l1 + Dm(10) ** -40:
                        say("LIPSCHITZ FAILS", D, q, z, d)
                    best = max(best, r)
                    F2 = smooth_direct(q, D, w, flat(data_osc, 3))
                    r2 = cabs((F[0] - F2[0], F[1] - F2[1])) / (D * l1)
                    track("lipschitz ratio |dF|/(D|dz|_1) (osc flat data)", r2, (D, q, z, d))
                    # one coordinate: 298 translation, ratio vs 4pi
                    if d[1] == 0:
                        t = sum((abs(u[a] - u2[a]) for a in range(q)), Dm(0)) / (D * dec(abs(d[0])))
                        track("translation ratio sum|dw|/(D|dx|) vs 4pi (298, given)", t, (D, q, x, d[0]))
        say("D=%d q=%d largest adverse Lipschitz ratio %.6f (8pi = %.6f)" % (D, q, best, 8 * PI))
    say("max |F| on osc data:", "%.12f" % MAX["sup |F| (osc data)"][0])


def part_local():
    say("== 3. local_error on exact points (grouped sums; direct sums cross-checked)")
    # (B, D, q, rho)
    cases = [(1, 5, 5, Fr(1, 8)), (2, 3, 3, Fr(1, 16)), (2, 3, 14, Fr(1, 16)), (3, 5, 33, Fr(1, 36)),
             (3, 5, 7, Fr(1, 10)), (4, 6, 52, Fr(1, 20)), (2, 7, 30, Fr(1, 9)), (5, 12, 25, Fr(1, 25)),
             (2, 128, 514, Fr(1, 5)), (2, 256, 514, Fr(1, 5)), (2, 512, 514, Fr(1, 5)), (2, 512, 600, Fr(1, 5)),
             (3, 300, 301, Fr(1, 8))]
    for B, D, q, rho in cases:
        coords = set()
        for a in range(B + 1):
            for s in (0, 1, -1, Fr(1, 2), Fr(-1, 2), 2, -2, Fr(3, 2), Fr(-3, 2), Fr(1, 10 ** 6)):
                x = Fr(a, B) + s * rho
                if 0 <= x < 1:
                    coords.add(x)
        for k in range(1, 12):
            coords.add(Fr(k, 12) + Fr(1, 997))
        coords.add(Fr(1) - rho / 2)
        coords.add(Fr(1) - 2 * rho)
        coords = sorted(coords)
        if q > 100:
            coords = [x for x in coords if x in (Fr(1, 4), Fr(3, 4), Fr(1, 2) + rho, Fr(1, 2) - rho, 1 - rho / 2,
                                                 Fr(1, 2), Fr(1, 4) + Fr(1, 997), Fr(1, 10 ** 6))]
            coords += [Fr(1, 4), Fr(3, 4), Fr(1, 2) + rho, Fr(1, 2) - rho]
            coords = sorted(set(coords))
        nb = nstrip = nboth = 0
        worst = Dm(0)
        for dname in ("ipow", "osc", "rat", "const"):
            fcell = DATA[dname]
            for x in coords:
                for y in coords:
                    z = (x, y)
                    e, ae, strip, m1, m2, F = error_point(q, D, B, rho, z, fcell)
                    if dname == "ipow":
                        nb += 1
                        h1, h2 = close_to(B, rho, x), close_to(B, rho, y)
                        nstrip += h1 or h2
                        nboth += h1 and h2
                    track("on-strip |F-f|/4", ae / 4, (B, D, q, rho, z, dname))
                    if dname == "const" and B >= 1:
                        track("constant data |F-f| (must be 0)", ae, (B, D, q, z))
                    if not strip:
                        bound = Dm(64) / (D * dec(rho))
                        if ae > bound + Dm(10) ** -40:
                            say("LOCAL_ERROR FAILS", B, D, q, rho, z, dname, ae)
                        if ae > 4 * (m1 + m2) + Dm(10) ** -40:
                            say("DECOMPOSITION FAILS", B, D, q, rho, z)
                        r = ae * D * dec(rho)
                        worst = max(worst, r)
                        track("local ratio |F-f|*D*rho vs 64", r, (B, D, q, rho, z, dname))
                        track("far mass ratio m*D*rho vs 8 (298, given)", max(m1, m2) * D * dec(rho),
                              (B, D, q, rho, z))
        # direct against grouped on a few points
        for z in [(coords[0], coords[-1]), (coords[len(coords) // 2], coords[1])]:
            if q <= 60 or z == (coords[0], coords[-1]):
                F1 = smooth_direct(q, D, z, flat(data_rat, B))
                F2 = smooth_cells(q, D, B, z, data_rat)
                STATS["direct_vs_cells"] = max(STATS["direct_vs_cells"], cabs((F1[0] - F2[0], F1[1] - F2[1])))
        say("B=%d D=%d q=%d rho=%s: %d points per datum, %d on the union, %d on both; max |F-f|*D*rho off strips"
            " = %.6f (64/(D rho) = %.6f)" % (B, D, q, rho, nb, nstrip, nboth, worst, 64 / (D * float(rho))))


def part_grid():
    say("== 4. grid_error on shifted curve samples, multipliers 1, i^j and the conjugate phase of the error")
    cases = [(1, 4, 4, Fr(1, 10)), (2, 3, 3, Fr(1, 16)), (2, 3, 14, Fr(1, 16)), (3, 5, 33, Fr(1, 36)),
             (3, 5, 5, Fr(1, 36)), (4, 6, 52, Fr(1, 20)), (2, 7, 31, Fr(1, 9)), (2, 512, 514, Fr(1, 5)),
             (2, 256, 514, Fr(1, 5))]
    samples = [(4, Fr(50), Fr(0)), (4, Fr(173, 3), Fr(-7, 4)), (9, Fr(50), Fr(3, 5)), (9, Fr(173, 3), Fr(23)),
               (16, Fr(61), Fr(-1, 2)), (25, Fr(401, 7), Fr(5, 3))]
    ncase = 0
    for B, D, q, rho in cases:
        for R, N, xi in samples:
            W, pts = curve_points(R, N, xi)
            thirds = [0, 0, 0]
            for j in W:
                thirds[min(2, floor(((j + xi) / N - Fr(1, 2)) * 12))] += 1
            for dname in ("ipow", "osc", "const"):
                if q > 100 and dname == "const":
                    continue
                errs, nbd = [], 0
                for p in pts:
                    e, ae, strip, m1, m2, F = error_point(q, D, B, rho, p, DATA[dname])
                    errs.append((e, ae))
                    nbd += strip
                n = len(W)
                adverse = sum((ae for _, ae in errs), Dm(0)) / n
                one = cabs((sum((e[0] for e, _ in errs), Dm(0)) / n, sum((e[1] for e, _ in errs), Dm(0)) / n))
                ip = [(Dm(1), Dm(0)), (Dm(0), Dm(1)), (Dm(-1), Dm(0)), (Dm(0), Dm(-1))]
                re = sum((ip[k % 4][0] * e[0] - ip[k % 4][1] * e[1] for k, (e, _) in enumerate(errs)), Dm(0)) / n
                im = sum((ip[k % 4][0] * e[1] + ip[k % 4][1] * e[0] for k, (e, _) in enumerate(errs)), Dm(0)) / n
                osc = cabs((re, im))
                rhs = Dm(64) / (D * dec(rho)) + Dm(4 * nbd) / n
                for name, lhs in (("adverse", adverse), ("one", one), ("i^j", osc)):
                    if lhs > rhs + Dm(10) ** -40:
                        say("GRID_ERROR FAILS", name, B, D, q, rho, R, N, xi, dname)
                track("grid ratio adverse LHS/RHS", adverse / rhs, (B, D, q, rho, R, N, xi, dname))
                ncase += 1
                if dname == "ipow":
                    say("B=%d D=%d q=%d rho=%s R=%d N=%s xi=%s: #W=%d thirds=%s boundary=%d adverse=%.6f"
                        " one=%.6f i^j=%.6f RHS=%.6f" % (B, D, q, rho, R, N, xi, n, thirds, nbd, adverse, one, osc,
                                                         rhs))
    say("grid cases:", ncase)
    say("empty sample: window(0, 1) =", window(Fr(0), Fr(1)), "-> both means 0 (Lean: x/0 = 0), LHS 0 <= RHS")


def part_contrib_controls():
    say("== 5. the contributed controls recomputed by own code (their parameters; R = 8)")
    trials = uneven = nonzero = 0
    worst = Dm(0)
    for B, D in ((2, 1), (2, 4), (3, 5)):
        rho = Fr(1, 12 * B)
        for q in (D, B * (2 * D + 1)):
            for const in (False, True):
                for xi in (Fr(0), Fr(-5, 3), Fr(1, 2), Fr(17)):
                    for N in (Fr(24), Fr(91, 3)):
                        W, pts = curve_points(8, N, xi)
                        thirds = [0, 0, 0]
                        for j in W:
                            thirds[floor(((j + xi) / N - Fr(1, 2)) * 12)] += 1
                        uneven += len(set(thirds)) > 1
                        fc = data_const if const else data_ipow
                        errs, nbd = [], 0
                        for p in pts:
                            e, ae, strip, m1, m2, F = error_point(q, D, B, rho, p, fc)
                            errs.append(ae)
                            nbd += strip
                        adv = sum(errs, Dm(0)) / len(W)
                        rhs = Dm(64) / (D * dec(rho)) + Dm(4 * nbd) / len(W)
                        assert adv <= rhs
                        worst = max(worst, adv / rhs)
                        nonzero += adv > Dm(10) ** -5
                        trials += 1
    say("curve cases %d, uneven thirds %d, adverse error > 1e-5 in %d, largest adverse LHS/RHS %.6f"
        % (trials, uneven, nonzero, worst))
    B, D, q, rho = 3, 5, 33, Fr(1, 36)
    one = Fr(1, 3)
    cs = [Fr(0), one - rho, one, one + rho, 1 - rho, 1 - rho / 2, 1 - 2 * rho, Fr(5, 6)]
    uni = both = 0
    for x in cs:
        for y in cs:
            h1, h2 = close_to(B, rho, x), close_to(B, rho, y)
            uni += h1 or h2
            both += h1 and h2
            error_point(q, D, B, rho, (x, y), data_ipow)
    say("edge cases %d: union hits %d, double hits %d" % (len(cs) ** 2, uni, both))
    B, D, q, rho = 2, 512, 514, Fr(1, 5)
    for z in ((Fr(1, 4), Fr(1, 4)), (Fr(1, 4), Fr(3, 4)), (Fr(3, 4), Fr(1, 4)), (Fr(3, 4), Fr(3, 4))):
        e, ae, strip, m1, m2, F = error_point(q, D, B, rho, z, data_ipow)
        say("D=512 q=514 z=%s: strip=%s |F-f|=%.3e  64/(D rho)=%.6f" % (z, strip, ae, 64 / (D * 0.2)))


def part_same_floor():
    say("== 6. same_floor exhaustively on exact rationals, and its mutants")
    tot = 0
    fails = {"as stated": 0, "a = B dropped": 0, "a = 0 dropped": 0, "open strips": 0, "Far strict": 0,
             "x outside [0,1) (x+1)": 0, "B = 1 as stated": 0}
    for B in (1, 2, 3, 5):
        for q in (7, 12, 30):
            for rho in (Fr(1, 10), Fr(1, 7), Fr(1, 12), Fr(1, 30), Fr(1, 2 * B + 1)):
                xs = {Fr(k, 5 * q * B) for k in range(5 * q * B)}
                for a in range(B + 1):
                    for s in (rho, -rho, 2 * rho, -2 * rho):
                        x = Fr(a, B) + s
                        if 0 <= x < 1:
                            xs.add(x)
                for x in xs:
                    for j in range(q):
                        y = Fr(j, q)
                        tot += 1
                        nf = not far(rho, x - y)
                        if not close_to(B, rho, x) and nf and cell(B, x) != cell(B, y):
                            fails["as stated"] += 1
                            if B == 1:
                                fails["B = 1 as stated"] += 1
                        if not close_to(B, rho, x, drop_top=True) and nf and cell(B, x) != cell(B, y):
                            fails["a = B dropped"] += 1
                        if not close_to(B, rho, x, drop_zero=True) and nf and cell(B, x) != cell(B, y):
                            fails["a = 0 dropped"] += 1
                        if not close_to(B, rho, x, strict=True) and nf and cell(B, x) != cell(B, y):
                            fails["open strips"] += 1
                        if not close_to(B, rho, x) and not far(rho, x - y, strict=True) and \
                                cell(B, x) != cell(B, y):
                            fails["Far strict"] += 1
                        x1 = x + 1
                        if not close_to(B, rho, x1) and not far(rho, x1 - y) and cell(B, x1) != cell(B, y):
                            fails["x outside [0,1) (x+1)"] += 1
    say("pairs (x, node) tested:", tot)
    for k, v in fails.items():
        say("  failures, %s: %d" % (k, v))


def part_mutants():
    say("== 7. mutants of the assignment")
    B, D, q, rho = 2, 512, 514, Fr(1, 5)
    bound = 64 / (D * 0.2)
    # (a) cell condition dropped: f jumps inside a cell, at x = 1/4 (off strip)
    fjump = lambda p: (Dm(2), Dm(0)) if frac(2 * p[0]) < Fr(1, 2) else (Dm(-2), Dm(0))
    for z in ((Fr(1, 4), Fr(1, 4)), (Fr(1, 4) + Fr(1, 10 ** 6), Fr(3, 4))):
        F = smooth_direct(q, D, z, fjump)
        fz = fjump(z)
        say("(a) cell condition dropped, z=%s off strips=%s: |F-f|=%.6f vs 64/(D rho)=%.6f" %
            (z, not (close_to(B, rho, z[0]) or close_to(B, rho, z[1])), cabs((F[0] - fz[0], F[1] - fz[1])), bound))
    say("(a') f constant on CLOSED squares: adjacent closed squares share edges, so f is constant on [0,1)^2:"
        " the hypothesis is stronger, the statement cannot fail (room)")
    # wall convention reversed: (a/B, (a+1)/B]; off strips nothing changes
    frev = lambda p: data_ipow(ceil(B * p[0]) - 1, ceil(B * p[1]) - 1)
    worst = 0
    for z in ((Fr(1, 4), Fr(1, 4)), (Fr(3, 4), Fr(1, 4)), (Fr(7, 10) + Fr(1, 999), Fr(1, 4))):
        F = smooth_direct(q, D, z, frev)
        fz = frev(z)
        worst = max(worst, float(cabs((F[0] - fz[0], F[1] - fz[1]))))
    say("(a'') cells (a/B,(a+1)/B] instead of [a/B,(a+1)/B): max |F-f| off strips %.6f <= %.6f (room: only open"
        " cells are used)" % (worst, bound))
    # (b) Small with bound 3
    f3 = lambda p: (Dm(3), Dm(0))
    F = smooth_direct(13, 6, (Fr(0), Fr(1, 3)), f3)
    say("(b) |f| <= 3, f = 3: |F| = %.12f > 2: sup_bound fails" % cabs(F))
    # (c) multiplier of modulus 2, corner point
    fcorner = lambda a, b: (Dm(2), Dm(0)) if (a, b) == (0, 0) else (Dm(-2), Dm(0))
    pts = [(Fr(1, 2) - Fr(k, 10 ** 9), Fr(1, 2) - Fr(k + 1, 10 ** 9)) for k in range(1, 4)]
    errs = [error_point(q, D, B, rho, p, fcorner) for p in pts]
    lhs1 = sum((r[1] for r in errs), Dm(0)) / len(pts)
    nbd = sum(r[2] for r in errs)
    rhs = Dm(64) / (D * dec(rho)) + Dm(4 * nbd) / len(pts)
    say("(c) corner sample, |G| = 1 adverse: %.6f <= RHS %.6f; |G| = 2 adverse: %.6f > RHS: fails"
        % (lhs1, rhs, 2 * lhs1))
    # (d) q = D - 1
    for D2 in (2, 3, 8, 30):
        F = smooth_direct(D2 - 1, D2, (Fr(0), Fr(0)), lambda p: (Dm(2), Dm(0)))
        say("(d) q = D - 1, D=%d, f = 2, z = node 0: |F| = %.12f (2(1+2/D)^2 = %.12f)" %
            (D2, cabs(F), 2 * (1 + 2 / D2) ** 2))
    # (e) sample point outside the unit square
    B1 = 1
    fout = lambda p: (Dm(2), Dm(0)) if (0 <= p[0] < 1 and 0 <= p[1] < 1) else (Dm(-2), Dm(0))
    z = (Fr(3, 2), Fr(1, 4))
    F = smooth_direct(q, D, z, fout)
    fz = fout(z)
    strip = close_to(B1, rho, z[0]) or close_to(B1, rho, z[1])
    say("(e) B=1, f=2 on the square, -2 outside (Small, Flat 1); z=(3/2,1/4) strip=%s: |F-f|=%.6f vs RHS %.6f:"
        " fails" % (strip, cabs((F[0] - fz[0], F[1] - fz[1])), bound))
    # (f) one strip only
    frow = lambda a, b: (Dm(2), Dm(0)) if b == 0 else (Dm(-2), Dm(0))
    z = (Fr(1, 4), Fr(1, 2) - Fr(1, 10 ** 6))
    e, ae, strip, m1, m2, F = error_point(q, D, B, rho, z, frow)
    say("(f) z=%s: on strip 1: %s, on strip 2: %s; |F-f|=%.6f; one-strip RHS (first coordinate) %.6f: fails"
        % (z, close_to(B, rho, z[0]), close_to(B, rho, z[1]), ae, bound))
    # (g) open strips: z exactly at distance rho from a wall
    worst = Dm(0)
    for z in ((Fr(1, 2) - rho, Fr(1, 4)), (Fr(1, 2) + rho, Fr(1, 2) + rho), (1 - rho, Fr(1, 4)), (rho, rho)):
        for dn in ("ipow", "osc", "rat"):
            e, ae, strip, m1, m2, F = error_point(q, D, B, rho, z, DATA[dn])
            worst = max(worst, ae)
    say("(g) open strips: at distance exactly rho the error is %.6f <= 64/(D rho) = %.6f: cannot fail (room)"
        % (worst, bound))
    # B = 1: f constant on the square, F = f exactly
    e, ae, strip, m1, m2, F = error_point(13, 6, 1, Fr(1, 10), (Fr(1, 3), Fr(1, 20)), data_osc)
    say("B=1: |F-f| = %.3e (exact 0 up to the arithmetic)" % ae)
    # node at distance exactly rho
    q2, D2, rho2 = 32, 8, Fr(1, 16)
    z = (Fr(5, 32), Fr(9, 32))
    near = [j for j in range(q2) if not far(rho2, z[0] - Fr(j, q2))]
    say("tie: q=32, rho=1/16, z1=5/32: nodes not Far =", near, "(3/32 and 7/32 at distance exactly rho are Far)")


def main():
    parts = [part_kernel, part_same_floor, part_sup_lip, part_local, part_contrib_controls, part_grid,
             part_mutants]
    sel = sys.argv[1:] or [str(k) for k in range(len(parts))]
    for k in sel:
        parts[int(k)]()
    say("== summary")
    for k, v in STATS.items():
        say("  %s: %.3e" % (k, v))
    for k, (v, w) in MAX.items():
        say("  max %s = %.9f at %s" % (k, v, w))
    say("8pi = %.9f" % (8 * PI))
    say("DONE")


if __name__ == "__main__":
    main()
