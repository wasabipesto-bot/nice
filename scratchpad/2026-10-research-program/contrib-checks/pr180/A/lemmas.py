# PR 180 referee A: exact tests of the finite lemmas of §1 and §4 (own code, written from the text).
# U: the union estimate of §1 (new): points of a union of p intervals (total length V') not covered by the global
#    cover are at most 2V'lam^(1/3) + 8V'eps + 2p + 2J; also the cited cover (<= 12 intervals of length R per cell)
#    and the short count 20 + 2V lam^(1/3) + 2R when V eps <= 1. Mutants that must fail somewhere.
# I: the interpolation estimate (13)/(14) at l = 1, 3, with the proof's own D (Vandermonde of the narrowest window).
import sys, random
from fractions import Fraction as F
from math import gcd, isqrt
rng = random.Random(18000)
fail = {}
cnt = {}
def bump(d, k, v=1): d[k] = d.get(k, 0) + v

def cube_le(lhs, coef, lam):  # lhs <= coef * lam^(1/3)  (lhs, coef, lam >= 0 rationals), exact
    if lhs <= 0: return True
    return lhs**3 <= coef**3 * lam

def nearest(v):  # nearest integer to a Fraction, ties down
    fl = v.numerator // v.denominator
    return fl if v - fl <= F(1, 2) else fl + 1

def run_union(N, lam, beta, gamma, eps):
    R2 = 2 * eps / lam  # R^2
    assert eps < F(1, 2) and eps * eps * R2 <= F(1, 576)
    hits = []
    for z in range(N):
        v = lam * z * z + beta * z + gamma
        m = nearest(v)
        if abs(v - m) < eps: hits.append((z, m))
    J = max(1, -((-N * eps.numerator) // eps.denominator))
    cell = lambda z: (z * eps.numerator) // eps.denominator  # cuts from the left at spacing 1/eps
    flatmid = set(); crossing = 0; percell = {}
    for (x, r), (y, s), (z, t) in zip(hits, hits[1:], hits[2:]):
        if cell(x) != cell(z):
            crossing += 1; continue
        if (s - r) * (z - y) == (t - s) * (y - x):
            flatmid.add(y); percell.setdefault(cell(x), []).append(y)
    bump(cnt, "U crossing triples"); bump(cnt, "U flat middles", len(flatmid))
    if crossing > 2 * (J - 1): bump(fail, "cited: crossing triples > 2(J-1)")
    for c, ys in percell.items():  # greedy minimum cover by closed intervals of length R
        ys.sort(); first = None; k = 0
        for y in ys:
            if first is None or F((y - first)**2) > R2: first = y; k += 1
        if k > 12: bump(fail, "cited: >12 intervals in a cell")
    zs = [z for z, _ in hits]
    # unions: random, around uncovered runs, whole domain, each cell, unit intervals at uncovered points
    unc = [z for z in zs if z not in flatmid]
    fams = []
    for p in (1, 2, 3, 5, 12):
        for _ in range(4):
            e = sorted(rng.randrange(N + 1) for _ in range(2 * p)); fams.append(list(zip(e[::2], e[1::2])))
    fams.append([(0, N)])
    runs = []; i = 0
    while i < len(zs):
        if zs[i] in flatmid: i += 1; continue
        j = i
        while j + 1 < len(zs) and zs[j + 1] not in flatmid: j += 1
        runs.append((zs[i], zs[j] + 1)); i = j + 1
    if runs:
        fams.append(runs); fams.append(runs[:3]); fams.append([max(runs, key=lambda t: t[1] - t[0])])
    for c in range(J):
        lo = -((-c * eps.denominator) // eps.numerator); hi = min(N, -((-(c + 1) * eps.denominator) // eps.numerator))
        if lo < hi: fams.append([(lo, hi)])
    if unc: fams.append([(z, z + 1) for z in unc[:50]])
    for iv in fams:
        iv = [(a, b_) for a, b_ in iv if a < b_]
        if not iv: continue
        iv.sort(); merged = []
        for a, b_ in iv:
            if merged and a <= merged[-1][1]: merged[-1] = (merged[-1][0], max(merged[-1][1], b_))
            else: merged.append((a, b_))
        p = len(merged); V = sum(b_ - a for a, b_ in merged)
        inU = [z for z in zs if any(a <= z < b_ for a, b_ in merged)]
        out = sum(1 for z in inU if z not in flatmid)
        bump(cnt, "U unions")
        if not cube_le(out - 8 * V * eps - 2 * p - 2 * J, 2 * V, lam): bump(fail, "TEXT union estimate")
        if not cube_le(out - 8 * V * eps - 2 * p - 2 * (J - 1), 2 * V, lam / 4): bump(fail, "sharp union (2^(2/3), 2J-2)")
        # mutants
        if not cube_le(out - 8 * V * eps - 2 * J, 2 * V, lam / 4): bump(cnt, "MUTANT no 2p fails")
        if not cube_le(out - 2 * p - 2 * J, 2 * V, lam / 4): bump(cnt, "MUTANT no 8V'eps fails")
        if not cube_le(len(inU) - 8 * V * eps - 2 * p - 2 * J, 2 * V, lam): bump(cnt, "MUTANT no cover fails")
        if not cube_le(out - 8 * V * eps - 2 * p, F(2 * V, 1), lam / 4): bump(cnt, "MUTANT no 2J fails (sharp)")
        if p == 1 and V * eps <= 1:
            bump(cnt, "U short counts")
            R = F(isqrt((R2 * 10**12).__floor__()) + 1, 10**6)  # R rounded up
            if not cube_le(len(inU) - 20 - 2 * R, 2 * V, lam): bump(fail, "short count 20+2V lam^(1/3)+2R")
            if not cube_le(len(inU) - 2 * R, 2 * V, lam / 4): bump(cnt, "MUTANT short count without 20 fails")

def union_tests():
    for N in (300, 1000, 3000):
        for den in (60, 120, 400, 997, 2000):
            for e in (1, 2, 3, 7):
                eps = F(e, den)
                if eps >= F(1, 2): continue
                lam_min = 1152 * eps**3
                for lamf in (1, 2, 5, 40):
                    lam = lam_min * lamf
                    for q in (1, 2, 3, 5, 7, 12, 29):  # beta near a rational of small denominator: many flat triples
                        for _ in range(2):
                            beta = F(rng.randrange(q), q) + F(rng.randrange(-3, 4), 7 * den * N)
                            gamma = F(rng.randrange(10**6), 10**6)
                            run_union(N, lam, beta, gamma, eps)

def interp_tests(trials):
    u = 2**15  # >= (l+1)2^(l+1)8^l = 32768 at l = 3; the lemma's constants only need this
    for _ in range(trials):
        l = rng.choice((1, 3)); r = rng.choice((1, 1, 2)) if l == 1 else 1
        p = l * (l + 1) // 2
        H = 16 * u**r * rng.choice((1, 2, 3))
        size = -(-H // u**r) + rng.choice((0, 0, 3, 40))
        b = 4 * u**(p * (r + 1) + 1) * H**l * rng.choice((1, 7, 2**20))
        q = rng.choice((1, 2, 3, 6, 12, 30, 7))
        mode = rng.choice(("even", "cluster", "random", "pairs"))
        cand = list(range(0, H, q))
        if mode == "even": step = max(1, len(cand) // size); J = cand[::step][:size]
        elif mode == "cluster": st = rng.randrange(len(cand) - size); J = cand[st:st + size // 2] + cand[-(size - size // 2):]
        elif mode == "random": J = sorted(rng.sample(cand, size))
        else:
            J = []
            for k in range(0, len(cand) - 1, max(2, 2 * len(cand) // size)):
                J += [cand[k], cand[k + 1]]
            J = J[:size]
        J = sorted(set(J))
        if len(J) < max(16, -(-H // u**r)): continue
        # F(j) = (integer poly in j/q, integral on multiples of q) + tiny perturbation of size <= 2/b on [0,H)
        ints = [rng.randrange(-50, 51) for _ in range(l + 1)]
        coef = [F(ints[i], q**i) for i in range(l + 1)]
        tot = F(2, b); pert = []
        for i in range(l + 1):
            share = tot / (l + 1) / max(1, H**i) * F(rng.randrange(0, 1001), 1000) * rng.choice((1, -1)); pert.append(share)
        coef = [coef[i] + pert[i] for i in range(l + 1)]
        Fv = lambda j: sum(coef[i] * j**i for i in range(l + 1))
        assert all(abs(Fv(j) - nearest(Fv(j))) <= F(2, b) for j in J)
        # (13)
        assert u**(p * (r + 1) + 1) * H**l <= F(b, 4)
        # the proof's sites: narrowest window of l+1 consecutive elements of J
        k0 = min(range(len(J) - l), key=lambda k: J[k + l] - J[k])
        sites = J[k0:k0 + l + 1]
        span = sites[-1] - sites[0]
        if span > 8 * u**r: bump(fail, "I span > 8u^r")
        s0 = [s - sites[0] for s in sites]
        D = 1
        for a in range(l + 1):
            for c in range(a + 1, l + 1): D *= s0[c] - s0[a]
        if D > u**(p * (r + 1)): bump(fail, "I D > u^(p(r+1))")
        bump(cnt, "I trials")
        bnd = [F(u**(p * (r + 1) + l * r + 1), b * H**i) for i in range(l + 1)]
        for i in range(l + 1):
            v = D * coef[i]; d = abs(v - nearest(v))
            if d > bnd[i]: bump(fail, f"I (14) fails at l={l}, i={i}")
            v1 = coef[i]; d1 = abs(v1 - nearest(v1))
            if d1 > bnd[i]: bump(cnt, "MUTANT D=1 fails")

if __name__ == "__main__":
    union_tests()
    interp_tests(int(sys.argv[1]) if len(sys.argv) > 1 else 600)
    for k in sorted(cnt): print("count", k, cnt[k])
    for k in sorted(fail): print("FAIL", k, fail[k])
    print("failures:", sum(fail.values()))
