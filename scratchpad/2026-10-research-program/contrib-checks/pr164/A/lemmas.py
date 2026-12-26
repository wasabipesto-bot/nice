"""PR 164 referee A: exact checks of the explicit lemmas and constants (own code, standard library only)."""
from fractions import Fraction as F
from math import gcd, isqrt
import sys

def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]

def tau(n):
    return len(divisors(n))

def digit(v, b, k):
    return (v // b**k) % b

fails = []

# ---- (a) section 2: Pr(g > G) <= tau(b) sqrt(3/G), all G >= 1, both gcds; squared exact form
NB = int(sys.argv[1]) if len(sys.argv) > 1 else 600
worst = (0, None)
for b in range(3, NB + 1):
    t = tau(b)
    for name, gfun in (("X", lambda u: gcd(2 * u, b)), ("Y", lambda u: gcd(3 * u * u, b))):
        gs = sorted(gfun(u) for u in range(b))
        for G in sorted({v - 1 for v in gs if v >= 2} | {1}):
            cnt = sum(1 for g in gs if g > G)
            p = F(cnt, b)
            # need p <= t*sqrt(3/G)  <=>  p^2 * G <= 3 t^2
            if p * p * G > 3 * t * t:
                fails.append(("a", b, name, G))
            r = p * p * G / (3 * t * t)
            if r > worst[0]:
                worst = (r, (b, name, G))
print("(a) Pr(g>G)<=tau sqrt(3/G): fails", [f for f in fails if f[0] == "a"][:5], "max ratio^2", float(worst[0]), worst[1])

# ---- (b) section 2: mean gcds and the position-zero collision
w = [0, 0, 0, 0]
for b in range(3, NB + 1):
    t = tau(b)
    m1 = F(sum(gcd(2 * u, b) for u in range(b)), b)
    m2 = F(sum(gcd(3 * u * u, b) for u in range(b)), b)
    m3 = F(sum(gcd(u * (2 - 3 * u) % b, b) for u in range(b)), b)
    # bound 6 tau^2 sqrt b  <=> m^2 <= 36 tau^4 b
    for j, m in enumerate((m1, m2, m3)):
        if m * m > 36 * t**4 * b:
            fails.append(("b", b, j))
        w[j] = max(w[j], float(m * m / (36 * t**4 * b)))
    # the sharper same-position bound used: <= 6 tau^2
    if m3 > 6 * t * t:
        fails.append(("b3sharp", b))
    # position zero: Pr(b | u^2 (u-1)) <= tau(b)/sqrt(b)  (union over splits of 1/sqrt b)
    p0 = F(sum(1 for u in range(b) if (u * u * (u - 1)) % b == 0), b)
    if p0 * p0 * b > t * t:
        fails.append(("b0", b))
    w[3] = max(w[3], float(p0 * p0 * b / (t * t)))
print("(b) mean-gcd and position-zero bounds: fails", [f for f in fails if f[0].startswith("b")][:5], "max ratios", w)

# ---- (c) section 4, i >= 2: for each R and each old position, |sum_t hits - b| <= g^2; and (d) congruence (4)
def grid_check(b, i):
    p = b**i; q = p // b; worst = 0
    for R in range(q):
        u = R % b
        gx, gy = gcd(2 * u, b), gcd(3 * u * u, b)
        tot = [[0] * (2 * i) for _ in range(2)]
        for t in range(b):
            r = R + q * t
            old = [digit(r * r, b, j) for j in range(i)] + [digit(r**3, b, j) for j in range(i)]
            A, B = digit(r * r, b, i), digit(r**3, b, i)
            for k, d in enumerate(old):
                tot[0][k] += gx if (A - d) % gx == 0 else 0
                tot[1][k] += gy if (B - d) % gy == 0 else 0
            # (4): any z with X=d, Y=e gives 2B-3uA+3ud-2e = 0 mod b
            for z in range(b):
                X, Y = (A + 2 * u * z) % b, (B + 3 * u * u * z) % b
                if X in old and Y in old and (2 * B - 3 * u * A + 3 * u * X - 2 * Y) % b:
                    fails.append(("d", b, i, r, z))
        for word, g in ((0, gx), (1, gy)):
            for x in tot[word]:
                dev = abs(x - b)
                if dev > g * g:
                    fails.append(("c", b, i, R, word, x, g))
                if g * g:
                    worst = max(worst, F(dev, g * g))
    return worst
wc = F(0)
for b in range(3, 31):
    wc = max(wc, grid_check(b, 2))
for b in range(3, 13):
    wc = max(wc, grid_check(b, 3))
print("(c,d) grid |sum-b|<=g^2 and congruence (4): fails", [f for f in fails if f[0] in "cd"][:5], "max dev/g^2", float(wc))

# ---- (e) section 5 expansions: Z mod b equals the displayed expression, exact rationals
def frac(x):
    return x - (x.numerator // x.denominator)
cnt = 0
for b in range(3, 16):
    # level one
    for u in range(b):
        A, B = u * u // b, u**3 // b
        for a in (2, 3):
            for c in (2, 3):
                d, e0 = u**a % b, u**c % b
                Z = 2 * B - 3 * u * A + 3 * u * d - 2 * e0
                expr = (F(-u**3, b * b) + F(3 * u**(a + 1) - 2 * u**c, b)
                        + F(3 * u, b) * frac(F(u * u, b)) - F(2, b) * frac(F(u**3, b)))
                if frac(F(Z, b) - expr) != 0:
                    fails.append(("e1", b, u, a, c))
                cnt += 1
    for i in (2, 3):
        p = b**i; q = p // b
        for R in range(0, q, max(1, q // 40)):
            u, w = R % b, R // b
            U, V = F(R * R, p), F(R**3, p)
            for t in range(b):
                r = R + q * t
                A, B = r * r // p % b, r**3 // p % b
                fx, fy = frac(U + F(2 * R * t, b)), frac(V + F(3 * R * R * t, b))
                for pos in range(i):
                    for wd in (2, 3):
                        lab = digit(r**wd, b, pos)
                        lab_star = digit(R**wd, b, pos) if True else 0
                        slope = (wd * R**(wd - 1)) % b if pos == i - 1 else 0
                        # affine old label claim: lab = lab_star' + slope t mod b, lab_star' = floor(R^wd/b^pos) mod b
                        if (R**wd // b**pos + slope * t - lab) % b:
                            fails.append(("aff", b, i, R, t, pos, wd))
                labs = [(digit(r**wd, b, pos), (R**wd // b**pos) % b, (wd * R**(wd - 1)) % b if pos == i - 1 else 0)
                        for pos in range(i) for wd in (2, 3)]
                for (d, ds, L) in labs:
                    for (e0, es, M) in labs:
                        Z = 2 * B - 3 * u * A + 3 * u * d - 2 * e0
                        expr = (2 * V - 3 * u * U + 3 * u * ds - 2 * es + (6 * R * w + 3 * u * L - 2 * M) * t
                                + (6 * R - 3 * u) * b**(i - 2) * t * t + 2 * b**(2 * i - 3) * t**3 + 3 * u * fx - 2 * fy)
                        if frac(F(Z, b) - expr / b) != 0:
                            fails.append(("e2", b, i, R, t))
                        cnt += 1
print("(e) Z expansions (levels 1, 2, 3) exact:", cnt, "cases, fails", [f for f in fails if f[0] in ("e1", "e2", "aff")][:5])

# ---- (f) exponent bookkeeping, exact fractions
g, h = F(1, 1000), F(2, 100)
ok = []
ok.append(("Weyl k=4 exponent 0.95/8 >= 0.11", F(95, 100) / 8 >= F(11, 100), F(95, 100) / 8))
ok.append(("Pr(g>G) exponent -g/2 = -0.0005", -g / 2 == F(-5, 10000), -g / 2))
ok.append(("level1 single-hit err tau G^2 H^-1/2", 2 * g - h / 2 < 0, 2 * g - h / 2))
ok.append(("level1 single-hit err tau^2 G^3 H b^-0.11", 3 * g + h - F(11, 100) < 0, 3 * g + h - F(11, 100)))
ok.append(("level1 sec4 k=2 denominators in [0.95,1.05]: [1-h, 1+g]", F(95, 100) <= 1 - h and 1 + g <= F(105, 100), (1 - h, 1 + g)))
ok.append(("level1 sec5 a=2 k=3: [2-h, 2] in [0.95, 2.05]", F(95, 100) <= 2 - h and 2 <= F(205, 100), 2 - h))
ok.append(("level1 sec5 a=3 k=4: [1-h, 1] in [0.95, 3.05] (constant 3 absorbed for large b)", F(95, 100) < 1 - h, 1 - h))
ok.append(("level2 sec5 k=2: 1-h-g >= 0.95 (constant 3 absorbed)", 1 - h - g > F(95, 100), 1 - h - g))
ok.append(("sec5 level1 W exponent h-0.11 < -h (so 2W << 1/H)", h - F(11, 100) < -h, h - F(11, 100)))
ok.append(("overlap total G*b^-0.019 exponent < 0", g - F(19, 1000) < 0, g - F(19, 1000)))
ok.append(("dead correction G b^-1/2", g - F(1, 2) < 0, g - F(1, 2)))
for o in ok:
    print("(f)", o[0], "->", o[1], o[2])
print("TOTAL FAILS", len(fails), fails[:10])
