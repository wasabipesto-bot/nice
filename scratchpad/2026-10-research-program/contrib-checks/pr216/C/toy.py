# R3 toy checks (exact fractions): sign+moment separation with G-weights; one-step multiplier; density minimum.
from fractions import Fraction as Fr
from itertools import product
import math, random

random.seed(216)

FR = Fr(1, 100)  # the .01; set to 1/4 below to make the max active at small p
def G(mc, k, p):
    # G_c(k) = prod_{j<k} p / max(mc - j, p/100), zero above mc
    if k > mc:
        return Fr(0)
    v = Fr(1)
    for j in range(k):
        v *= Fr(p) / max(Fr(mc - j), FR * p)
    return v

def weight(letters, F, Q, p):
    if len(set(letters)) != len(letters) or any(x not in F for x in letters):
        return Fr(0)
    mc = {c: sum(1 for x in F if x % Q == c) for c in range(Q)}
    kc = {c: sum(1 for x in letters if x % Q == c) for c in range(Q)}
    w = Fr(1)
    for c in range(Q):
        w *= G(mc[c], kc[c], p)
    return w

def separated(low, up, F, Q, p):
    # 4^i 512^(2i) E_signs E_Z [ Glow * phiup ], E Z_c^k = 512^-k G_c(k) exactly; i = number of pairs
    i2 = len(low) + len(up)
    vals = sorted(set(low) | set(up))
    mc = {c: sum(1 for x in F if x % Q == c) for c in range(Q)}
    tot = Fr(0)
    for signs in product((1, -1), repeat=len(vals)):
        sg = dict(zip(vals, signs))
        lo = (len(set(low)) == len(low) and all(x in F and sg[x] == 1 for x in low))
        hi = (len(set(up)) == len(up) and all(x in F and sg[x] == -1 for x in up))
        if not (lo and hi):
            continue
        kc = {c: sum(1 for x in low + up if x % Q == c) for c in range(Q)}
        z = Fr(1)
        for c in range(Q):
            z *= Fr(1, 512 ** kc[c]) * G(mc[c], kc[c], p)
        tot += z
    tot /= 2 ** len(vals)
    return tot * 2 ** i2 * 512 ** i2

p, Q = 7, 3
b = p * Q
bad = 0; n = 0
for trial in range(400):
    F = set(random.sample(range(1, b), random.randint(2, 12)))
    low = [random.randrange(1, b) for _ in range(random.choice((2, 4)))]
    up = [random.randrange(1, b) for _ in range(2)]
    if random.random() < .5:  # force all letters in F to test nonzero cases
        pool = sorted(F)
        low = [random.choice(pool) for _ in low]; up = [random.choice(pool) for _ in up]
    n += 1
    if separated(low, up, F, Q, p) != weight(low + up, F, Q, p):
        bad += 1
print("separation identity, p=7 Q=3:", n, "cases,", bad, "mismatches")

# one-step multiplier: letters drawn uniformly among the p letters of a fixed bin; E[ratio] = r/max(r,.01p) <= 1
FR = Fr(1, 4)  # threshold p/4 so that r < threshold occurs at p = 5, 7, 31
worst = Fr(0); cases = 0; active = 0
for p in (5, 7, 31):
    Q = 3
    for trial in range(25):
        b = p * Q
        F = set(random.sample(range(1, b), random.randint(1, min(b - 1, 2 * p))))
        used = set(random.sample(sorted(F), random.randint(0, len(F) - 1))) if len(F) > 1 else set()
        c1, c2 = random.randrange(Q), random.randrange(Q)
        base = weight(sorted(used), F, Q, p)
        if base == 0:
            continue
        r1 = sum(1 for x in F if x % Q == c1 and x not in used)
        active += (0 < r1 < FR * p)
        e = Fr(0)
        for a1 in range(p):
            L1 = c1 + Q * a1
            for a2 in range(p):
                L2 = c2 + Q * a2
                e += weight(sorted(used) + [L1, L2], F, Q, p) / base
        e /= p * p
        cases += 1
        worst = max(worst, e)
print("pair multiplier E[G-ratio * allowed] over", cases, "cases: max =", worst, "(<= 1 expected); cases with 0<r1<threshold:", active)
FR = Fr(1, 100)

# density 1 + 2 sum_k G(k) 512^-k cos(kt): minimum on a grid for the extremal bin mc = p
for p in (5, 31):
    mins = min(1 + 2 * sum(float(G(p, k, p)) / 512 ** k * math.cos(k * t) for k in range(1, p + 1))
               for t in [2 * math.pi * u / 500 for u in range(500)])
    print("p =", p, "mc = p: min density on grid =", round(mins, 6), "(bound 53/103 =", round(53 / 103, 6), ")")
