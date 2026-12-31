#!/usr/bin/env python3
"""Referee B, pull request 292: own checks written from TRANSFER.md §§1-2.4 and the recorded
definitions (C4.77-C4.79 as compile reports 2026-12-30c/d print them). Standard library only.
Exact rationals (Fraction) for every sample, cut, count, weight and phase argument; the exponential
e(x) = exp(2 pi i x) evaluated in Decimal at 90 significant digits after exact reduction of x mod 1
(Taylor series to a term below 1e-95; |theta| <= pi). Error of each evaluation below 1e-85
(checked: | |e(x)|^2 - 1 | and e(1/4) - i); every sum below has fewer than 10^5 terms, so every
compared quantity carries an absolute error below 1e-78. Identities are accepted at 1e-70;
inequalities are tested as  lhs <= rhs + 1e-70  and the margins are printed.
Size limits: at most 4000 samples per grid, box radius at most 6, at most 400 grids."""
import sys
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext
from math import floor, ceil
from itertools import product

getcontext().prec = 90
TOL = Dc("1e-70")
MAXS, MAXL, MAXG = 4000, 6, 400


def atan_inv(n):
    x = Dc(1) / n; x2 = x * x; s = x; t = x; k = 1
    while True:
        t = -t * x2; k += 2; d = t / k
        if abs(d) < Dc("1e-100"): break
        s += d
    return s


PI = 16 * atan_inv(5) - 4 * atan_inv(239)
_cache = {}


def e(x):
    """exp(2 pi i x) for a Fraction x, as (re, im) Decimals."""
    y = x - floor(x)
    if y > Fr(1, 2): y -= 1
    if y in _cache: return _cache[y]
    th = 2 * PI * Dc(y.numerator) / Dc(y.denominator)
    c = Dc(1); s = th; tc = Dc(1); ts = th; n = 0; t2 = th * th
    while True:
        tc = -tc * t2 / ((2 * n + 1) * (2 * n + 2))
        ts = -ts * t2 / ((2 * n + 2) * (2 * n + 3))
        c += tc; s += ts; n += 1
        if abs(tc) < Dc("1e-95") and abs(ts) < Dc("1e-95"): break
    _cache[y] = (c, s)
    return (c, s)


def add(a, b): return (a[0] + b[0], a[1] + b[1])
def sub(a, b): return (a[0] - b[0], a[1] - b[1])
def mul(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def sc(r, a): return (r * a[0], r * a[1])
def conj(a): return (a[0], -a[1])
def ab2(a): return a[0] * a[0] + a[1] * a[1]
Z = (Dc(0), Dc(0))
def C(re, im=0): return (Dc(re.numerator) / Dc(re.denominator) if isinstance(re, Fr) else Dc(re),
                         Dc(im.numerator) / Dc(im.denominator) if isinstance(im, Fr) else Dc(im))


def csum(it):
    s = Z
    for v in it: s = add(s, v)
    return s


R8 = (Dc(1) / Dc(8)).sqrt()          # 1/sqrt 8, error < 1e-89

# ---------------------------------------------------------------- evaluation self-check
def selfcheck():
    worst = Dc(0)
    for y in _cache.values():
        worst = max(worst, abs(ab2(y) - 1))
    q = e(Fr(1, 4)); h = e(Fr(1, 2))
    return worst, abs(q[0]) + abs(q[1] - 1), abs(h[0] + 1) + abs(h[1])


def box(L): return [(u, v) for u in range(-L, L + 1) for v in range(-L, L + 1)]
def freqs(L): return [k for k in box(L) if k != (0, 0)]


def poly_at(a, z):
    """sum_k a[k] e(k1 z1 + k2 z2) for rational z."""
    return csum(mul(c, e(k[0] * z[0] + k[1] * z[1])) for k, c in a.items())


# ---------------------------------------------------------------- test families (sup <= 1 by construction)
def families(L):
    """Each entry: (name, coefficient dict, reason for sup<=1). Coefficients outside box(L) never used."""
    U = [C(0, 1), C(-1), C(Fr(3, 5), Fr(4, 5)), C(Fr(-5, 13), Fr(12, 13))]   # unimodular
    F = [("zero", {}, "l1=0"), ("const", {(0, 0): C(Fr(3, 5), Fr(-4, 5))}, "l1=1"),
         ("const1", {(0, 0): C(1)}, "l1=1")]
    if L == 0: return F
    corners = [(L, 0), (-L, 0), (0, L), (0, -L), (L, L), (-L, -L), (L, -L), (-L, L), (1, 0), (0, -1)]
    for n, k in enumerate(corners):
        F.append(("phase%s" % (k,), {k: U[n % 4]}, "monomial"))
    F.append(("cosCorner", {(L, L): C(Fr(1, 2)), (-L, -L): C(Fr(1, 2))}, "l1=1"))
    F.append(("antiCorner", {(L, -L): C(0, Fr(1, 2)), (-L, L): C(Fr(-1, 2))}, "l1=1"))
    F.append(("mixC", {(0, 0): C(Fr(1, 8), Fr(1, 8)), (L, 0): C(0, Fr(1, 5)), (0, L): C(Fr(-1, 5)),
                       (-L, 0): C(Fr(1, 5)), (0, -L): C(0, Fr(1, 5))}, "l1<1"))
    # Rudin-Shapiro type: (1 + e(Lx) + e(Ly) - e(Lx+Ly)) i/sqrt8 ; |P|+|Q|<=sqrt8, l1 = sqrt2 > 1
    F.append(("RS2d", {(0, 0): (Dc(0), R8), (L, 0): (Dc(0), R8), (0, L): (Dc(0), R8), (L, L): (Dc(0), -R8)},
              "|1+z|+|1-z|<=sqrt8"))
    if L >= 2:   # the notes' example i z^{-1}(1+z+z^2-z^3)/sqrt8 in the first coordinate
        F.append(("notes1d", {(-1, 0): (Dc(0), R8), (0, 0): (Dc(0), R8), (1, 0): (Dc(0), R8), (2, 0): (Dc(0), -R8)},
                  "|1+z|+|1-z|<=sqrt8"))
    return F


def l1(a): return sum((ab2(c)).sqrt() for c in a.values())
def l2(a): return sum(ab2(c) for c in a.values())


# ---------------------------------------------------------------- part 1: orthogonality, alias, Parseval
def coord_sum_exact(h, q):
    """sum_{a<q} e(h a / q), exactly: q if q|h, else 0 (counts of h*a mod q are uniform on the
    subgroup g Z/q, g = gcd(h,q) < q, whose roots of unity sum to 0). Returns the integer and a flag."""
    counts = {}
    for a in range(q): counts[(h * a) % q] = counts.get((h * a) % q, 0) + 1
    if h % q == 0: return q
    from math import gcd
    g = gcd(h, q)
    assert set(counts) == set(range(0, q, g)) and len(set(counts.values())) == 1
    return 0


def part1(out):
    out.append("== Part 1: character Gram matrix on the q x q grid, Parseval, recovery ==")
    for L in range(0, 5):
        B = box(L)
        for q in sorted({2 * L + 1, 2 * L + 2, 2 * L + 3} | ({2 * L} if L else set()) | ({L + 1} if L else set())):
            alias = 0; numerr = Dc(0)
            for k in B:
                for kk in B:
                    h = (k[0] - kk[0], k[1] - kk[1])
                    ex = coord_sum_exact(h[0], q) * coord_sum_exact(h[1], q)
                    if k != kk and ex != 0: alias += 1
                    if L <= 2:  # numeric confirmation of the exact value
                        num = csum(e(Fr(h[0] * a + h[1] * b, q)) for a in range(q) for b in range(q))
                        numerr = max(numerr, abs(num[0] - ex) + abs(num[1]))
            # constant-coefficient recovery (exact_mean) and Parseval for every family
            pars = []; mean_ok = True; rec_ok = True; pars_ok = True
            for name, a, why in families(L):
                vals = [poly_at(a, (Fr(x, q), Fr(y, q))) for x in range(q) for y in range(q)]
                gm = sc(Dc(1) / (q * q), csum(vals))
                if abs(gm[0] - a.get((0, 0), Z)[0]) + abs(gm[1] - a.get((0, 0), Z)[1]) > TOL: mean_ok = False
                en = sum(ab2(v) for v in vals) / (q * q)
                if abs(en - l2(a)) > TOL: pars_ok = False; pars.append((name, str(en)[:12], str(l2(a))[:12]))
                for k in B:
                    r = sc(Dc(1) / (q * q), csum(mul(v, conj(e(Fr(k[0] * x + k[1] * y, q))))
                                                for v, (x, y) in zip(vals, product(range(q), repeat=2))))
                    t = a.get(k, Z)
                    if abs(r[0] - t[0]) + abs(r[1] - t[1]) > TOL: rec_ok = False
            out.append("L=%d q=%d (2L<q: %s): aliased ordered pairs %d; numeric err of Gram %s; "
                       "mean ok %s; recovery ok %s; Parseval ok %s %s" %
                       (L, q, 2 * L < q, alias, "%.1e" % numerr if L <= 2 else "n/a", mean_ok, rec_ok, pars_ok,
                        pars[:3] if pars else ""))
    # the alias of the corners at q = 2L, by hand-size example; and the grid-points-only sup mutant
    for L in (1, 2, 3):
        q = 2 * L
        a = {(L, L): C(Fr(1, 2)), (-L, -L): C(Fr(1, 2))}
        en = sum(ab2(poly_at(a, (Fr(x, q), Fr(y, q)))) for x in range(q) for y in range(q)) / (q * q)
        lam = Dc(10)
        b = {(L, L): (lam, Dc(0)), (-L, -L): (-lam, Dc(0))}
        mx = max(ab2(poly_at(b, (Fr(x, q), Fr(y, q)))).sqrt() for x in range(q) for y in range(q))
        out.append("alias L=%d q=2L=%d: grid energy of (e(L,L)+e(-L,-L))/2 = %s (true 1/2); "
                   "10(e(L,L)-e(-L,-L)): max on the q-grid %.1e, coefficient energy %s" %
                   (L, q, str(en)[:8], mx, l2(b)))
    # l1 > 1 with sup <= 1: dense sampling (not a proof; the proof is |1+z|+|1-z| <= sqrt 8)
    for name in ("RS2d", "notes1d"):
        a = dict((n, c) for n, c, _ in families(2))[name]
        Q = 96
        mx = max(ab2(poly_at(a, (Fr(x, Q), Fr(y, Q)))) for x in range(Q) for y in range(Q)).sqrt()
        out.append("%s at L=2: l1 = %s, l2^2 = %s, max |g| on a 96x96 grid = %s" %
                   (name, str(l1(a))[:10], str(l2(a))[:10], str(mx)[:12]))


# ---------------------------------------------------------------- part 2: the discrepancy on shifted grids
def grid_setup(R, N, xi, M):
    w = Fr(1, 4 * M)
    lo = floor(N / 2 - xi) - 3; hi = ceil(3 * N / 4 - xi) + 3
    assert hi - lo < MAXS
    I = [j for j in range(lo, hi) if Fr(1, 2) <= (j + xi) / N < Fr(3, 4)]
    # record's partition: J_i = [1/2 + i w, 1/2 + (i+1) w)
    parts = [[j for j in I if Fr(1, 2) + i * w <= (j + xi) / N < Fr(1, 2) + (i + 1) * w] for i in range(M)]
    # Lean's window as recorded: Ico ceil(N x - xi) ceil(N (x+w) - xi)
    lean_I = list(range(ceil(N * Fr(1, 2) - xi), ceil(N * Fr(3, 4) - xi)))
    lean_parts = [list(range(ceil(N * (Fr(1, 2) + i * w) - xi), ceil(N * (Fr(1, 2) + (i + 1) * w) - xi)))
                  for i in range(M)]
    assert lean_I == I and lean_parts == parts, "window definition differs from the record's membership"
    assert sorted(sum(parts, [])) == I
    sel_ok = True; boundary = 0
    for i, P in enumerate(parts):
        for j in P:
            t = Fr(j + xi, N)
            x = (t - Fr(1, 2)) / w
            cell = max(0, floor(x))
            if cell != i or cell >= M: sel_ok = False
            if x == i: boundary += 1
    return w, I, parts, sel_ok, boundary


def analyse(R, N, xi, M, L, out, mut):
    w, I, parts, sel_ok, boundary = grid_setup(R, N, xi, M)
    nI = len(I)
    grid = (R <= N and N * w >= 2)
    if any(len(P) == 0 for P in parts):
        out.append("  skip (empty interval) R=%s N=%s xi=%s M=%d" % (R, N, xi, M)); return None
    P = [Fr(len(Pj), nI) for Pj in parts]
    assert sum(P) == 1
    Fq = freqs(L)
    # S_J(k): mean over J's own samples of e(R(u t^2 + v t^3)), unreduced phase
    S = []
    for Pj in parts:
        ts = [Fr(j + xi, N) for j in Pj]
        S.append({k: sc(Dc(1) / len(ts), csum(e(R * (k[0] * t * t + k[1] * t ** 3)) for t in ts)) for k in box(L)})
    mass_J = [sum(ab2(S[i][k]) for k in Fq) for i in range(M)]
    mass = sum(Dc(P[i].numerator) / Dc(P[i].denominator) * mass_J[i] for i in range(M))
    fams = families(L)
    res = {"cases": 0, "maxratio": Dc(0), "where": None, "id_err": Dc(0), "fail": 0, "minmargin": None}

    def run(assign, label):
        # assign: list of M coefficient dicts
        # direct observed: fractional parts and the floor selector
        tot = Z
        for j in I:
            t = Fr(j + xi, N)
            cell = max(0, floor((t - Fr(1, 2)) / w))
            z = ((R * t * t) - floor(R * t * t), (R * t ** 3) - floor(R * t ** 3))
            tot = add(tot, poly_at(assign[cell], z))
        obs = sc(Dc(1) / nI, tot)
        target = csum(sc(Dc(P[i].numerator) / Dc(P[i].denominator), assign[i].get((0, 0), Z)) for i in range(M))
        grouped = Z; second = Dc(0); id_err = Dc(0); ok = True
        for i in range(M):
            ts = [Fr(j + xi, N) for j in parts[i]]
            lm = sc(Dc(1) / len(ts), csum(poly_at(assign[i], (R * t * t, R * t ** 3)) for t in ts))
            err = sub(lm, assign[i].get((0, 0), Z))
            ident = csum(mul(assign[i].get(k, Z), S[i][k]) for k in Fq if k in assign[i])
            id_err = max(id_err, abs(err[0] - ident[0]) + abs(err[1] - ident[1]))
            a2 = sum(ab2(assign[i][k]) for k in Fq if k in assign[i])
            cs1 = a2 * mass_J[i]
            if not (ab2(err) <= cs1 + TOL and cs1 <= mass_J[i] + TOL): ok = False
            pi = Dc(P[i].numerator) / Dc(P[i].denominator)
            grouped = add(grouped, sc(pi, lm)); second += pi * ab2(err)
        id_err = max(id_err, abs(obs[0] - grouped[0]) + abs(obs[1] - grouped[1]))
        d2 = ab2(sub(obs, target))
        if not (d2 <= second + TOL and second <= mass + TOL): ok = False
        res["cases"] += 1; res["id_err"] = max(res["id_err"], id_err)
        if not ok or id_err > TOL: res["fail"] += 1; out.append("  FAIL %s" % label)
        if mass > 0:
            r = d2 / mass
            if r > res["maxratio"]: res["maxratio"] = r; res["where"] = label
            m = mass - d2
            if res["minmargin"] is None or m < res["minmargin"]: res["minmargin"] = m
        return obs, target, d2

    n = len(fams)
    for off in range(n):                                   # different polynomials on different intervals
        run([fams[(i + off) % n][1] for i in range(M)], "rot%d" % off)
    for f in fams:                                         # the same polynomial everywhere
        run([f[1]] * M, "same:" + f[0])
    if L >= 1:                                             # adversarial: aligned monomial / cosine per interval
        al, co = [], []
        for i in range(M):
            k = max(Fq, key=lambda k: ab2(S[i][k]))
            s = S[i][k]; m = ab2(s).sqrt()
            al.append({k: (s[0] / m, -s[1] / m)} if m > 0 else {})
            # same phase on k and -k with total l1 = 1 (sup <= 1)
            sm = S[i][(-k[0], -k[1])]
            co.append({k: sc(Dc(1) / 2, (s[0] / m, -s[1] / m)), (-k[0], -k[1]): sc(Dc(1) / 2, (sm[0] / m, -sm[1] / m))}
                      if m > 0 else {})
        run(al, "aligned-monomial"); run(co, "aligned-cosine")
        # the best single frequency used on every interval with one common phase
        best = max(Fq, key=lambda k: ab2(csum(sc(Dc(P[i].numerator) / Dc(P[i].denominator), S[i][k]) for i in range(M))))
        run([{best: C(1)}] * M, "common-best")

    # ---------------- mutants
    uneq = len(set(len(Pj) for Pj in parts)) > 1
    # (m1) weights 1/M in the target, constant tests of alternating sign (L any)
    cons = [{(0, 0): C(1 if i % 2 == 0 else -1)} for i in range(M)]
    obs, tg, d2 = run(cons, "consts")
    tgM = csum(sc(Dc(1) / M, cons[i][(0, 0)]) for i in range(M))
    d2M = ab2(sub(obs, tgM))
    mut.setdefault("weights_1/M", []).append((d2M > mass + TOL, uneq))
    # (m2) observed as the unweighted mean of the local means (each interval's own count), target with P_J
    lms = [sc(Dc(1), cons[i][(0, 0)]) for i in range(M)]
    obs2 = sc(Dc(1) / M, csum(lms))
    mut.setdefault("own_count_mean", []).append((ab2(sub(obs2, tg)) > mass + TOL, uneq))
    # (m3) origin kept: error of the constant polynomial 1 measured without removing a(0)
    mut.setdefault("origin_kept", []).append((Dc(1) > mass + TOL, True))
    # (m4) Bounded on one interval only: interval 1 (if any) gets 100 x a pure phase at the aligned frequency
    if L >= 1 and M >= 2:
        k = max(Fq, key=lambda k: ab2(S[1][k])); s = S[1][k]; m = ab2(s).sqrt()
        big = [dict() for _ in range(M)]
        big[1] = {k: sc(Dc(100) / m, conj(s))} if m > 0 else {}
        _, _, d2b = run_quiet(big, I, xi, N, R, w, P, M)
        mut.setdefault("bounded_one_interval", []).append((d2b > mass + TOL, True))
    # (m5) selector: ceiling-minus-one (differs from the floor exactly on left boundaries), and plain ceiling
    if M >= 2 and boundary > 0:
        tests = [{(0, 0): C(1)} if i % 2 == 0 else {(0, 0): C(-1)} for i in range(M)]
        for name, selfun in (("ceil-1", lambda x: max(0, ceil(x) - 1)), ("ceil", lambda x: ceil(x))):
            tot = Z; bad = False
            for j in I:
                t = Fr(j + xi, N); c = selfun((t - Fr(1, 2)) / w)
                if c >= M: bad = True; c = M - 1   # out of range: Lean would read A M (unconstrained)
                tot = add(tot, tests[c][(0, 0)])
            o = sc(Dc(1) / nI, tot)
            mut.setdefault("selector_" + name, []).append((ab2(sub(o, csum(sc(Dc(P[i].numerator) / Dc(P[i].denominator), tests[i][(0, 0)]) for i in range(M)))) > mass + TOL, bad))
    return res, nI, [len(Pj) for Pj in parts], grid, sel_ok, boundary, mass


def run_quiet(assign, I, xi, N, R, w, P, M):
    tot = Z
    for j in I:
        t = Fr(j + xi, N)
        cell = max(0, floor((t - Fr(1, 2)) / w))
        z = ((R * t * t) - floor(R * t * t), (R * t ** 3) - floor(R * t ** 3))
        tot = add(tot, poly_at(assign[cell], z))
    obs = sc(Dc(1) / len(I), tot)
    tg = csum(sc(Dc(P[i].numerator) / Dc(P[i].denominator), assign[i].get((0, 0), Z)) for i in range(M))
    return obs, tg, ab2(sub(obs, tg))


def part2(out, mut, configs):
    out.append("== Part 2: |observed - target|^2 against the weighted mean square (mass) ==")
    tot = {"grids": 0, "cases": 0, "fail": 0}
    gmax = (Dc(0), None); idmax = Dc(0); sqrt_mut = []
    for (R, N, xi, M, L) in configs:
        r = analyse(R, N, xi, M, L, out, mut)
        if r is None: continue
        res, nI, counts, grid, sel_ok, boundary, mass = r
        tot["grids"] += 1; tot["cases"] += res["cases"]; tot["fail"] += res["fail"]
        idmax = max(idmax, res["id_err"])
        if res["maxratio"] > gmax[0]: gmax = (res["maxratio"], (R, N, xi, M, L, res["where"]))
        if mass < 1: tot["small"] = tot.get("small", 0) + 1
        out.append("R=%s N=%s xi=%s M=%d L=%d Grid=%s nI=%d counts=%s boundary-samples=%d selector ok=%s "
                   "mass=%.4e max|D|^2/mass=%.4f (%s) id err %.1e fails %d" %
                   (R, N, xi, M, L, grid, nI, counts, boundary, sel_ok, mass, res["maxratio"], res["where"],
                    res["id_err"], res["fail"]))
        # sqrt mutant: |Delta| <= mass ?  using the largest ratio case: |Delta| = sqrt(ratio*mass)
        if mass > 0 and mass < 1:
            sqrt_mut.append((res["maxratio"] * mass).sqrt() > mass)
    out.append("TOTAL grids %d (mass < 1 on %d), comparisons %d, failures %d, largest identity error %.1e" %
               (tot["grids"], tot.get("small", 0), tot["cases"], tot["fail"], idmax))
    out.append("LARGEST |observed-target|^2 / mass = %.6f at %s" % (gmax[0], gmax[1]))
    out.append("mutant sqrt at doubled exponent (|D| <= mass with mass<1): fails on %d of %d grids" %
               (sum(sqrt_mut), len(sqrt_mut)))


def main():
    out = []; mut = {}
    part1(out)
    configs = []
    Rs = [Fr(13, 2), Fr(50), Fr(1000, 3), Fr(997, 2)]
    for M in (1, 2, 3, 5):
        Ns = [Fr(8 * M), 400 * M + Fr(1, 3), Fr(1000 * M), Fr(2357 * M, 3)]
        for L in (0, 1, 2, 3):
            for n, N in enumerate(Ns):
                for xi in ((Fr(0), Fr(-7, 5), Fr(64, 3)) if n == 0 else (Fr(0), Fr(64, 3))):
                    R = Fr(13, 2) if n == 0 else Rs[(n + L + M) % 4]
                    configs.append((R, N, xi, M, L))
    configs.append((Fr(997, 2), Fr(800), Fr(1, 2), 5, 4))   # one larger box
    configs.append((Fr(2000), Fr(600), Fr(0), 3, 2))       # outside Grid: R > N
    configs.append((Fr(13, 2), Fr(9), Fr(0), 3, 1))        # outside Grid: N w < 2
    assert len(configs) <= MAXG
    part2(out, mut, configs)
    out.append("== Mutants (fails = number of grids on which the mutated inequality fails) ==")
    for k, v in mut.items():
        if not v: continue
        out.append("%s: fails on %d of %d grids (second flag true on %d)" %
                   (k, sum(1 for a, b in v if a), len(v), sum(1 for a, b in v if b)))
    w, q1, h1 = selfcheck()
    out.append("exponential self-check over %d cached values: max ||e|^2-1| = %.1e; |e(1/4)-i| = %.1e; "
               "|e(1/2)+1| = %.1e" % (len(_cache), w, q1, h1))
    print("\n".join(out))


if __name__ == "__main__":
    main()
