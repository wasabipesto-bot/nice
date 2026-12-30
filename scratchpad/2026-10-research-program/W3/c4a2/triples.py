# C4A2 item 4 (d): the prefix triple tests of P §4 (7), exact rational coefficients, at moderate b.
# For random admissible parameters (J, alpha, beta on the mesh b^-4, alpha in [1/2, 2] with ||q alpha|| >= 6/b for
# 1 <= q <= floor(sqrt b), digit e), compute every coefficient exactly by cutting each t-interval at the integer
# crossings and at the ends of J, then: the per-letter cost d_l, max_l d_l against the written bound (sqrt(b)+14)/b,
# sum_l d_l = 3w, and w <= |J|/b^2 + 2/b. Also (part 2) the exact mean of L(Z) for Z a uniform z-subset of a set C by
# enumerating all z-subsets (exhaustive, tiny), against (z)_3/(|C|)_3 * L(C).
import itertools, math, random, sys
from fractions import Fraction as F

def frac_dist(x):
    return abs(x - round(x))

def admissible(alpha, b):
    r = math.isqrt(b)
    return all(frac_dist(q * alpha) >= F(6, b) for q in range(1, r + 1))

def coefficients(b, J, alpha, beta, e):
    lo, hi = J
    coef = {}
    for r in range(b):
        v0 = b * r + e
        # t in [0,1) with v = v0 + t in [lo, hi)
        t_lo = max(F(0), lo - v0); t_hi = min(F(1), hi - v0)
        if t_hi <= t_lo:
            continue
        x0 = alpha * v0 + beta
        cuts = [t_lo, t_hi]
        kmin = math.floor(x0 + alpha * t_lo) + 1
        kmax = math.ceil(x0 + alpha * t_hi) - 1
        for kk in range(kmin, kmax + 1):
            t = (kk - x0) / alpha
            if t_lo < t < t_hi:
                cuts.append(t)
        cuts = sorted(set(cuts))
        for u, w in zip(cuts, cuts[1:]):
            mid = (u + w) / 2
            N = math.floor(x0 + alpha * mid) % (b * b)
            c, f = divmod(N, b)
            tri = (r, c, f)
            if len(set(tri)) < 3:
                continue
            coef[tri] = coef.get(tri, F(0)) + (w - u) / b
    return coef

def part1(b, ntests, seed):
    rng = random.Random(seed)
    mesh = b ** 4
    worst = F(0); worst_ratio = 0.0
    lines = []
    for tno in range(ntests):
        while True:
            alpha = F(rng.randrange(mesh // 2, 2 * mesh + 1), mesh)
            if admissible(alpha, b):
                break
        beta = F(rng.randrange(0, b * b * mesh), mesh)
        e = rng.randrange(b)
        x1 = F(rng.randrange(0, b * b * mesh), mesh); x2 = F(rng.randrange(0, b * b * mesh), mesh)
        if tno % 2 == 0:
            x1, x2 = F(0), F(b * b)
        J = (min(x1, x2), max(x1, x2))
        coef = coefficients(b, J, alpha, beta, e)
        w = sum(coef.values())
        d = {}
        for tri, cf in coef.items():
            for l in tri:
                d[l] = d.get(l, F(0)) + cf
        dmax = max(d.values()) if d else F(0)
        bound = (math.sqrt(b) + 14) / b
        ok_sum = sum(d.values()) == 3 * w
        ok_w = w <= (J[1] - J[0]) / (b * b) + F(2, b)
        ok_max = float(dmax) <= bound
        worst_ratio = max(worst_ratio, float(dmax) / bound)
        lines.append(f"  test {tno}: alpha={float(alpha):.6f} |J|/b^2={float((J[1]-J[0])/(b*b)):.4f} w={float(w):.6f} "
                     f"max d_l={float(dmax):.5f} bound={bound:.5f} 2/sqrt(b)={2/math.sqrt(b):.5f} "
                     f"sum d=3w {ok_sum} w<=|J|/b^2+2/b {ok_w} max<=bound {ok_max}")
    print(f"b={b}: {ntests} admissible tests, worst max d_l / bound = {worst_ratio:.3f}")
    for ln in lines:
        print(ln)

def part2(seed):
    rng = random.Random(seed)
    n = 12; C = [0, 1, 2, 4, 5, 7, 8, 9, 10, 11]; z = 7
    # a random subprobability on distinct triples of [0,n)
    tris = [t for t in itertools.permutations(range(n), 3)]
    pick = rng.sample(tris, 40)
    raw = [rng.randrange(1, 10) for _ in pick]
    tot = sum(raw)
    coef = {t: F(x, 2 * tot) for t, x in zip(pick, raw)}  # total mass 1/2
    LC = sum(cf for t, cf in coef.items() if all(v in C for v in t))
    subs = list(itertools.combinations(C, z))
    EL = sum(sum(cf for t, cf in coef.items() if all(v in S for v in t)) for S in subs) / len(subs)
    pred = F(z * (z - 1) * (z - 2), len(C) * (len(C) - 1) * (len(C) - 2)) * LC
    print(f"part 2: n={n} |C|={len(C)} z={z} subsets={len(subs)} E L(Z)={EL} (z)_3/(|C|)_3 L(C)={pred} equal={EL == pred}"
          f" <= (z/|C|)^3 L(C): {EL <= F(z, len(C))**3 * LC}")

if __name__ == "__main__":
    for b in (400, 900, 1600):
        part1(b, 6, b)
    part2(5)
