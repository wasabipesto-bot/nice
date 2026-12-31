# Referee A, pull request 300: own small checks (standard library only; a few seconds).
# Part 1 exact (Fractions); parts 2-4 in double precision (error stated in the output).
import cmath, math, sys
from fractions import Fraction as Fr
from math import floor

LIMIT = 200000  # size limit on the number of cases in every loop
out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# ---- Part 1: the cell lemma (ordinary, same_floor), exact, with the ties -----------------------
def close_to(B, rho, x, strict=False):
    # some integer a with |x - a/B| <= rho (strict: <); a = 0..B suffices for x in [0,1)
    for a in range(-1, B + 2):
        d = abs(x - Fr(a, B))
        if (d < rho if strict else d <= rho):
            return True
    return False

def far(rho, t, strict=False):
    # every integer z has |t - z| >= rho (strict: >)
    for z in range(floor(t) - 1, floor(t) + 3):
        d = abs(t - z)
        if (d <= rho if strict else d < rho):
            return False
    return True

M = 16
grid = [Fr(k, M) for k in range(M)]
rhos = [Fr(k, 2 * M) for k in range(1, M + 1)]
cases = fails = 0
mut = {"Far strict": 0, "closeTo strict": 0, "both strict": 0}
for B in (1, 2, 3, 4, 6):
    for rho in rhos:
        for x in grid:
            for y in grid:
                cases += 1
                assert cases < LIMIT
                if not close_to(B, rho, x) and not far(rho, x - y):
                    if not (abs(x - y) < rho and floor(B * x) == floor(B * y)):
                        fails += 1
                for name, sc, sf in (("Far strict", False, True), ("closeTo strict", True, False),
                                     ("both strict", True, True)):
                    if not close_to(B, rho, x, sc) and not far(rho, x - y, sf):
                        if floor(B * x) != floor(B * y):
                            mut[name] += 1
say("Part 1 (exact): cases", cases, "failures of same_floor as stated:", fails)
say("  mutants, cases with different floors:", mut)

# ---- Part 2: constants ------------------------------------------------------------------------
pi_lo, pi_hi = Fr(314159265358979, 10**14), Fr(314159265358980, 10**14)
say("Part 2: 64 + 36*pi^2 in [%.10f, %.10f]" % (float(64 + 36 * pi_lo**2), float(64 + 36 * pi_hi**2)))
say("  4*9*pi^2 = 36*pi^2; 4*(8+8) = 64")
# smallest admissible sizes: 100g < min(c,1-4c) <= 1/5 so g < 1/500, i >= ceil(100/g) >= 50001, b >= 10*i
say("  b >= 500010, i >= 50001; gamma*i >= 100, so b^(gamma*i/2) >= 500010^50")
l = 50 * math.log10(500010) - math.log10(float(64 + 36 * pi_hi**2))
say("  hence the bound of record_error is at most 10^(-%.2f) on the whole range (float log, error < 1e-9)" % l)
say("  record gradient constant (continuous Fejer, Cauchy-Schwarz): int|F_D'| <= 2*sqrt(D)*2*pi*sqrt(sum a^2)/D"
    " <= 4*pi*D/sqrt(3); per coordinate with |f|<=2: 8*pi*D/sqrt(3); Lean: 8*pi*D")

# ---- Part 3: the Lean F on small grids: local_error and lipschitz ratios (double precision) ----
def weight(q, D, x, j):
    t = x - j / q
    s = sum(cmath.exp(2j * math.pi * a * t) for a in range(D))
    return abs(s) ** 2 / D / q

def smooth(q, D, f, z):
    w1 = [weight(q, D, z[0], j) for j in range(q)]
    w2 = [weight(q, D, z[1], k) for k in range(q)]
    return sum(w1[j] * w2[k] * f(j / q, k / q) for j in range(q) for k in range(q)), sum(w1) * sum(w2)

def make_f(B, seed):
    vals = {}
    for a in range(B):
        for b in range(B):
            th = 2 * math.pi * ((a * 7 + b * 13 + seed * 5) % 11) / 11
            vals[(a, b)] = 2 * cmath.exp(1j * th) if (a + b + seed) % 2 else -2
    return lambda x, y: vals[(min(int(floor(B * x)), B - 1), min(int(floor(B * y)), B - 1))]

def dist_line(B, x):
    return min(abs(x - a / B) for a in range(B + 1))

worst_local = 0.0; worst_lip = 0.0; worst_mass = 0.0; n_local = n_lip = 0
for (q, D, B) in ((12, 3, 2), (20, 5, 4), (30, 6, 3), (28, 7, 4)):
    for seed in range(2):
        f = make_f(B, seed)
        for rho in (1.0 / (2 * B) - 1e-9, 1.0 / (4 * B), 1.0 / (8 * B)):
            for s1 in range(9):
                for s2 in range(9):
                    z = ((s1 + 0.37) / 9, (s2 + 0.71) / 9)
                    if dist_line(B, z[0]) <= rho or dist_line(B, z[1]) <= rho:
                        continue
                    Fz, m = smooth(q, D, f, z)
                    worst_mass = max(worst_mass, abs(m - 1))
                    r = abs(Fz - f(*z)) * D * rho
                    worst_local = max(worst_local, r); n_local += 1
                    assert n_local < LIMIT
        for s in range(20):
            z = ((s * 0.137) % 1, (s * 0.291) % 1)
            w = (z[0] + 0.003 * (s % 5 - 2), z[1] - 0.002 * (s % 3 - 1))
            l1 = abs(z[0] - w[0]) + abs(z[1] - w[1])
            if l1 == 0:
                continue
            r = abs(smooth(q, D, f, z)[0] - smooth(q, D, f, w)[0]) / (D * l1)
            worst_lip = max(worst_lip, r); n_lip += 1
say("Part 3 (double precision; |mass - 1| at most %.1e): %d off-strip points, largest |F - f|*D*rho = %.4f"
    " (Lean: 64); %d pairs, largest |F(z)-F(w)|/(D*l1) = %.4f (Lean: 8*pi = %.4f)"
    % (worst_mass, n_local, worst_local, n_lip, worst_lip, 8 * math.pi))

# ---- Part 4: the Lean F is a trigonometric polynomial with DISCRETE coefficients ----------------
# F(z) = sum_k kappa(k1) kappa(k2) fq(k) e(k.z), kappa(k) = 1 - |k|/D, fq(k) = q^-2 sum_nodes f(node) e(-k.node)
q, D, B = 12, 3, 2
f = make_f(B, 1)
def fq(k1, k2):
    return sum(f(j / q, l / q) * cmath.exp(-2j * math.pi * (k1 * j + k2 * l) / q)
               for j in range(q) for l in range(q)) / q**2
coef = {(k1, k2): (1 - abs(k1) / D) * (1 - abs(k2) / D) * fq(k1, k2)
        for k1 in range(-D + 1, D) for k2 in range(-D + 1, D)}
err = 0.0
for s in range(25):
    z = ((s * 0.173) % 1, (s * 0.419) % 1)
    poly = sum(c * cmath.exp(2j * math.pi * (k[0] * z[0] + k[1] * z[1])) for k, c in coef.items())
    err = max(err, abs(poly - smooth(q, D, f, z)[0]))
# the continuous coefficient of the step function at k = (1, 0), against the discrete one
def cont(k1, k2):
    tot = 0
    for a in range(B):
        for b in range(B):
            v = f((a + 0.5) / B, (b + 0.5) / B)
            def I(k, a):
                if k == 0:
                    return 1 / B
                return (cmath.exp(-2j * math.pi * k * (a + 1) / B) - cmath.exp(-2j * math.pi * k * a / B)) / (-2j * math.pi * k)
            tot += v * I(k1, a) * I(k2, b)
    return tot
say("Part 4: Lean F (q=12, D=3, B=2) equals the degree-(D-1) polynomial with coefficients"
    " kappa*kappa*fq up to %.1e (double precision)" % err)
say("  coefficient at k=(1,0): discrete fq = %.6f, continuous f^ = %.6f (they differ: a different object)"
    % (abs(fq(1, 0)), abs(cont(1, 0))))
print("\n".join(out))
