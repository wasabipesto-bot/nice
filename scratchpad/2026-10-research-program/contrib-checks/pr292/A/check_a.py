"""Referee A, pull request 292: own exact / high-precision checks (standard library only).

Part 1  exact orthogonality of characters on the q x q grid, in Z[zeta_q] (reduction modulo the
        cyclotomic polynomial), for L = 0..4 and q = 2L, 2L+1, 2L+2; aliased pairs listed at q = 2L.
Part 2  recovery, exact mean and Parseval at q = 2L+1 (50-digit Decimal) for Gaussian-rational
        coefficients, and the wrong energy at q = 2L (opposite corners and one-axis edges).
Part 3  the notes' example i z^-1 (1+z+z^2-z^3)/sqrt 8: |P|^2 = 4 + 2cos t - 2cos 3t exactly
        (autocorrelation), max 4 + 16/(3 sqrt 3) < 8; absolute coefficient sum sqrt 2 > 1.
Part 4  exact selector / partition: the floor cell = the index of the half-open window for every
        sample of I, boundary hits counted; the ceiling selector fails on a boundary; weights sum to 1.
Part 5  direct comparisons at 60 digits: observed (fractional parts, floor selector, one denominator)
        against the regrouped form, |local error|^2 <= local sum, |observed - target|^2 <= mass,
        on the contributor's 528 configurations rebuilt from its published parameters and families,
        plus own extra configurations (integer R, larger L, random complex families normalised by
        an exact sup bound).
"""
import sys
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as F
from itertools import product
from math import ceil, floor
import random

getcontext().prec = 60
LIMIT = 3_000_000          # size limit: total number of base exponentials evaluated
count_exp = 0

# ---------- Part 1: exact cyclotomic arithmetic ----------
def poly_divmod(a, b):
    a = a[:]
    out = [0] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and any(a):
        if a[-1] == 0:
            a.pop(); continue
        c = a[-1] // b[-1]
        assert c * b[-1] == a[-1]
        sh = len(a) - len(b)
        out[sh] = c
        for i, x in enumerate(b):
            a[sh + i] -= c * x
        a.pop()
    while a and a[-1] == 0:
        a.pop()
    return out, a

_cyc = {}
def cyclo(n):
    if n in _cyc: return _cyc[n]
    p = [-1] + [0] * (n - 1) + [1]
    for d in range(1, n):
        if n % d == 0:
            p, r = poly_divmod(p, cyclo(d)); assert not r
    while p and p[-1] == 0: p.pop()
    _cyc[n] = p
    return p

def block_is_zero(q, d):
    """sum_{x<q} zeta_q^(d x) == 0 in Z[zeta_q]? exact."""
    v = [0] * q
    for x in range(q):
        v[(d * x) % q] += 1
    _, r = poly_divmod(v, cyclo(q)) if q > 1 else ([], [sum(v)])
    return not any(r), v

def part1(out):
    out.append("PART 1  exact orthogonality on the q x q grid (Z[zeta_q])")
    for L in range(0, 5):
        box = list(product(range(-L, L + 1), repeat=2))
        for q in ([2 * L] if L else []) + [2 * L + 1, 2 * L + 2]:
            bad = []
            for p in box:
                for k in box:
                    d1, d2 = p[0] - k[0], p[1] - k[1]
                    z1, _ = block_is_zero(q, d1)
                    z2, _ = block_is_zero(q, d2)
                    nonzero = not (z1 or z2)
                    # when nonzero the value is q^2 exactly iff q | d1 and q | d2
                    if nonzero:
                        assert d1 % q == 0 and d2 % q == 0
                    if (p != k) and nonzero:
                        bad.append((p, k))
            corners = ((L, L), (-L, -L)) in bad
            out.append(f"  L={L} q={q:2d}: box {len(box):3d} modes, Gram = q^2 I: {not bad}; "
                       f"aliased ordered pairs {len(bad)}; corner (L,L)~(-L,-L) aliased: {corners}")
            if q > 2 * L:
                assert not bad
            else:
                assert corners
                # every alias has coordinate differences in {0, +-2L}
                assert all(abs(p[0]-k[0]) in (0, 2*L) and abs(p[1]-k[1]) in (0, 2*L) for p, k in bad)

# ---------- Decimal trig ----------
def dpi():
    getcontext().prec += 10
    def arctan_inv(x):
        x = Dm(x); s = t = 1 / x; n = 1; x2 = x * x; sign = 1
        while True:
            t /= x2; n += 2; sign = -sign
            term = t / n
            if term < Dm(10) ** (-(getcontext().prec + 2)): break
            s += sign * term
        return s
    p = 16 * arctan_inv(5) - 4 * arctan_inv(239)
    getcontext().prec -= 10
    return +p
PI = dpi()

def cexp(fr):
    """e(fr) for a Fraction fr: exact reduction mod 1, then 60-digit Taylor (error < 1e-55)."""
    global count_exp
    count_exp += 1
    assert count_exp < LIMIT
    x = fr - floor(fr)
    if x > F(1, 2): x -= 1
    th = 2 * PI * Dm(x.numerator) / Dm(x.denominator)
    c = s = Dm(0); term = Dm(1); n = 0
    while True:
        if n % 4 == 0: c += term
        elif n % 4 == 1: s += term
        elif n % 4 == 2: c -= term
        else: s -= term
        n += 1
        term = term * th / n
        if abs(term) < Dm(10) ** -58: break
    return (c, s)

def cmul(a, b): return (a[0]*b[0] - a[1]*b[1], a[0]*b[1] + a[1]*b[0])
def cadd(a, b): return (a[0]+b[0], a[1]+b[1])
def csub(a, b): return (a[0]-b[0], a[1]-b[1])
def cscale(r, a): return (r*a[0], r*a[1])
def cabs2(a): return a[0]*a[0] + a[1]*a[1]
def cconj(a): return (a[0], -a[1])
ONE = (Dm(1), Dm(0)); ZERO = (Dm(0), Dm(0))
def cpow(z, n):
    if n < 0: return cpow(cconj(z), -n)   # |z| = 1 up to the stated error
    r = ONE
    for _ in range(n): r = cmul(r, z)
    return r

def evaluate(a, ex, ey):
    """a: dict (u,v)->complex Decimal pair; ex = e(x), ey = e(y)."""
    tot = ZERO
    for (u, v), c in a.items():
        tot = cadd(tot, cmul(c, cmul(cpow(ex, u), cpow(ey, v))))
    return tot

def D(x): return Dm(x.numerator) / Dm(x.denominator) if isinstance(x, F) else Dm(x)
def cnum(re, im=0): return (D(F(re)), D(F(im)))

# ---------- Part 2 ----------
def part2(out, rng):
    out.append("PART 2  recovery, exact mean, Parseval at q=2L+1; alias energy at q=2L (60 digits)")
    worst = Dm(0)
    for L in range(0, 4):
        box = list(product(range(-L, L + 1), repeat=2))
        for trial in range(3):
            a = {k: cnum(F(rng.randint(-9, 9), 7), F(rng.randint(-9, 9), 5)) for k in box}
            for q in (2 * L + 1, 2 * L + 3):
                ez = [cexp(F(x, q)) for x in range(q)]
                vals = {(x, y): evaluate(a, ez[x], ez[y]) for x in range(q) for y in range(q)}
                qq = Dm(q * q)
                mean = cscale(1 / qq, sum_c(vals.values()))
                worst = max(worst, cabs2(csub(mean, a[(0, 0)])))
                en = sum(cabs2(v) for v in vals.values()) / qq
                worst = max(worst, abs(en - sum(cabs2(c) for c in a.values())))
                for k in box:
                    rec = ZERO
                    for (x, y), v in vals.items():
                        rec = cadd(rec, cmul(v, cconj(cmul(cpow(ez[x], k[0]), cpow(ez[y], k[1])))))
                    worst = max(worst, cabs2(csub(cscale(1 / qq, rec), a[k])))
    out.append(f"  largest deviation (squared modulus or absolute) over all checks: {worst:.3E}")
    assert worst < Dm(10) ** -40
    for L in range(1, 4):
        q = 2 * L
        ez = [cexp(F(x, q)) for x in range(q)]
        for name, a in (("corners (L,L),(-L,-L)", {(L, L): cnum(F(1, 2)), (-L, -L): cnum(F(1, 2))}),
                        ("edges (L,0),(-L,0)", {(L, 0): cnum(F(1, 2)), (-L, 0): cnum(F(1, 2))})):
            en = sum(cabs2(evaluate(a, ez[x], ez[y])) for x in range(q) for y in range(q)) / Dm(q * q)
            out.append(f"  L={L} q=2L {name}: true energy 1/2, grid energy {en:.6f}")
            assert abs(en - 1) < Dm(10) ** -40

def sum_c(it):
    t = ZERO
    for z in it: t = cadd(t, z)
    return t

# ---------- Part 3 ----------
def part3(out):
    out.append("PART 3  the notes' example i z^-1 (1+z+z^2-z^3)/sqrt 8")
    P = [1, 1, 1, -1]
    ac = [sum(P[j] * P[j + l] for j in range(len(P) - l)) for l in range(len(P))]
    out.append(f"  autocorrelation of (1,1,1,-1): {ac}  => |P|^2 = 4 + 2cos t + 0cos 2t - 2cos 3t")
    assert ac == [4, 1, 0, -1]
    # 2c - 2(4c^3 - 3c) = 8c - 8c^3, max over [-1,1] at c = 1/sqrt3: 16/(3 sqrt 3); square 256/27 < 16
    out.append(f"  max of 8c-8c^3 on [-1,1] is 16/(3*sqrt 3), its square {F(256,27)} < 16, so max|P|^2 < 8;"
               f" sup|g|^2 = (4 + 16/(3 sqrt 3))/8 = {(4 + 16 / (3 * 3 ** 0.5)) / 8:.6f}")
    assert F(256, 27) < 16
    out.append("  coefficient absolute sum 4/sqrt 8 = sqrt 2 > 1; energy 4/8 = 1/2; frequencies -1..2, so L = 2")

# ---------- Part 4/5 ----------
def windows(N, xi, M):
    w = F(1, 4 * M)
    full = list(range(ceil(N * F(1, 2) - xi), ceil(N * F(3, 4) - xi)))
    wins = [list(range(ceil(N * (F(1, 2) + i * w) - xi), ceil(N * (F(1, 2) + (i + 1) * w) - xi)))
            for i in range(M)]
    return w, full, wins

def part4(out, configs):
    out.append("PART 4  exact selector and partition")
    hits = fails_ceiling = 0
    for (M, N, xi) in configs:
        w, full, wins = windows(N, xi, M)
        assert N * w >= 2
        assert sorted(sum(wins, [])) == full and len(sum(wins, [])) == len(full)
        assert sum(F(len(x), len(full)) for x in wins) == 1
        assert all(len(x) > 0 for x in wins)
        for i, ws in enumerate(wins):
            for j in ws:
                t = (j + xi) / N
                y = (t - F(1, 2)) / w
                assert floor(y) == i and 0 <= y
                if y == i:
                    hits += 1
                # mutant: ceil(y) - 1 (agrees with the floor except exactly on a left boundary)
                if ceil(y) - 1 != i: fails_ceiling += 1
    out.append(f"  {len(configs)} grids: floor selector = window index on every sample; windows partition the"
               f" samples of I; every window nonempty; weights sum to 1 exactly")
    out.append(f"  samples exactly on a left boundary: {hits}; samples where the mutant ceil(y)-1 differs: {fails_ceiling}")
    assert hits > 0 and fails_ceiling == hits

def families(L):
    """the contributor's published families (data, rebuilt here)."""
    s8 = Dm(8).sqrt()
    fam = [{}, {(0, 0): cnum(F(6, 10), F(-8, 10))}]
    if L:
        fam += [{(L, L): cnum(0, 1)}, {(-L, -L): cnum(-1)},
                {(L, -L): cnum(0, F(1, 2)), (-L, L): cnum(F(-1, 2))},
                {(0, 0): cnum(F(1, 8), F(1, 8)), (L, 0): cnum(0, F(2, 10)), (0, L): cnum(F(-2, 10)),
                 (-L, 0): cnum(F(2, 10)), (0, -L): cnum(0, F(2, 10))}]
    if L >= 2:
        fam.append({(k - 1, 0): (Dm(0), Dm(s) / s8) for k, s in enumerate([1, 1, 1, -1])})
    return fam

def comparison(R, M, N, xi, L, coeff, stats):
    w, full, wins = windows(N, xi, M)
    modes = [k for k in product(range(-L, L + 1), repeat=2) if k != (0, 0)]
    cache = {}
    def base(t):
        if t not in cache:
            # fractional parts exactly: z = ({R t^2}, {R t^3})
            x, y = R * t * t, R * t * t * t
            cache[t] = (cexp(x - floor(x)), cexp(y - floor(y)), cexp(x), cexp(y))
        return cache[t]
    nI = len(full)
    # observed: one denominator, floor selector, fractional parts
    obs = ZERO
    for j in full:
        t = (j + xi) / N
        i = floor((t - F(1, 2)) / w)
        ex, ey, _, _ = base(t)
        obs = cadd(obs, evaluate(coeff[i], ex, ey))
    obs = cscale(1 / Dm(nI), obs)
    target = ZERO; grouped = ZERO; mass = Dm(0)
    for i, ws in enumerate(wins):
        pr = Dm(len(ws)) / Dm(nI)
        a = coeff[i]
        # means S_i(k) without reducing the curve
        S = {}
        for k in modes:
            tot = ZERO
            for j in ws:
                _, _, ex, ey = base((j + xi) / N)
                tot = cadd(tot, cmul(cpow(ex, k[0]), cpow(ey, k[1])))
            S[k] = cscale(1 / Dm(len(ws)), tot)
        err = sum_c(cmul(a.get(k, ZERO), S[k]) for k in modes)
        loc = sum(cabs2(s) for s in S.values())
        # local mean computed directly
        lm = sum_c(evaluate(a, *base((j + xi) / N)[2:]) for j in ws)
        lm = cscale(1 / Dm(len(ws)), lm)
        a0 = a.get((0, 0), ZERO)
        stats["expand"] = max(stats["expand"], cabs2(csub(csub(lm, a0), err)))
        m1 = loc - cabs2(err)
        stats["local_margin"] = min(stats["local_margin"], m1)
        target = cadd(target, cscale(pr, a0))
        grouped = cadd(grouped, cscale(pr, lm))
        mass += pr * loc
    stats["regroup"] = max(stats["regroup"], cabs2(csub(obs, grouped)))
    lhs = cabs2(csub(obs, target))
    stats["global_margin"] = min(stats["global_margin"], mass - lhs)
    if mass > 0:
        stats["ratio"] = max(stats["ratio"], lhs / mass)
    uneven = len(set(len(x) for x in wins)) > 1
    eq = cscale(1 / Dm(M), sum_c(c.get((0, 0), ZERO) for c in coeff))
    changed = cabs2(csub(target, eq)) > Dm(10) ** -40
    return uneven, changed

def sup_normalise(a, L, rng):
    """scale a so that sup|poly| <= 1 provably: by sum of |coefficients| (exact upper bound)."""
    s = sum(cabs2(c).sqrt() for c in a.values())
    return {k: cscale(1 / s, c) for k, c in a.items()} if s > 0 else a

def part5(out, rng):
    out.append("PART 5  direct comparisons (60 digits; each exponential error < 1e-55)")
    stats = {"expand": Dm(0), "regroup": Dm(0), "local_margin": Dm(10), "global_margin": Dm(10), "ratio": Dm(0)}
    cases = uneven = changed = 0
    R = F(13, 2)
    for L in range(4):
        fam = families(L)
        for M in (1, 3, 5):
            for N, xi, off in product((F(8 * M), 10 * M + F(1, 3)), (F(0), F(-7, 5), F(1, 2), F(64, 3)),
                                      range(len(fam))):
                assert R <= N
                coeff = [fam[(i + off) % len(fam)] for i in range(M)]
                u, c = comparison(R, M, N, xi, L, coeff, stats)
                cases += 1; uneven += u; changed += c
    out.append(f"  contributor's configurations rebuilt: {cases} comparisons, {uneven} with unequal counts, "
               f"{changed} where weights 1/M would change the target")
    s1 = dict(stats)
    # own extra cases: integer R, L up to 4, random complex families, larger M, irrational-looking shifts
    extra = 0
    for (R, L, M, N, xi) in [(F(7), 4, 4, F(37, 1), F(3, 7)), (F(11), 2, 6, F(49) + F(2, 9), F(-5, 11)),
                             (F(29, 3), 3, 2, F(17), F(1, 1)), (F(5), 1, 7, F(57), F(13, 17)),
                             (F(64), 4, 3, F(64), F(0)), (F(9), 0, 2, F(16), F(1, 3))]:
        assert R <= N and N * F(1, 4 * M) >= 2
        for trial in range(4):
            box = list(product(range(-L, L + 1), repeat=2))
            coeff = []
            for i in range(M):
                a = {k: cnum(F(rng.randint(-20, 20), 13), F(rng.randint(-20, 20), 11)) for k in box
                     if rng.random() < 0.6}
                coeff.append(sup_normalise(a, L, rng))
            comparison(R, M, N, xi, L, coeff, stats)
            extra += 1
    out.append(f"  own extra cases: {extra} (integer and fractional R, L = 0..4, M up to 7, random complex"
               f" coefficients normalised by their absolute sum)")
    for name, st in (("contributor's set", s1), ("all", stats)):
        out.append(f"  {name}: max |expansion error|^2 {st['expand']:.2E}; max |observed - regrouped|^2 "
                   f"{st['regroup']:.2E}; min local margin {st['local_margin']:.3E}; min global margin "
                   f"{st['global_margin']:.3E}; max |obs-target|^2/mass {st['ratio']:.6f}")
    assert stats["expand"] < Dm(10) ** -40 and stats["regroup"] < Dm(10) ** -40
    assert stats["local_margin"] > -Dm(10) ** -40 and stats["global_margin"] > -Dm(10) ** -40

def main():
    rng = random.Random(292)
    out = []
    part1(out)
    part2(out, rng)
    part3(out)
    cfg = [(M, N, xi) for M in (1, 3, 5) for N in (F(8 * M), 10 * M + F(1, 3))
           for xi in (F(0), F(-7, 5), F(1, 2), F(64, 3))]
    cfg += [(4, F(37), F(3, 7)), (6, F(49) + F(2, 9), F(-5, 11)), (2, F(17), F(1)), (7, F(57), F(13, 17)),
            (3, F(64), F(0)), (2, F(16), F(1, 3)), (10, F(80), F(0)), (10, F(80), F(1, 2))]
    part4(out, cfg)
    part5(out, rng)
    out.append(f"base exponentials evaluated: {count_exp}")
    out.append("ALL ASSERTIONS PASSED")
    print("\n".join(out))

if __name__ == "__main__":
    main()
