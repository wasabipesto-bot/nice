#!/usr/bin/env python3
# PR 74 referee A: independent test of XII16 Lemmas 1-3, Proposition 4 and its two tests, and of the
# Lean integer dictionary of Wall.lean (my own code; the contributed test.py was not run or copied).
# Exact arithmetic only (Fractions and integers). Usage: python3 -I t74.py SEED NCASES
import sys, random, math
from fractions import Fraction as Fr

seed = int(sys.argv[1]); NC = int(sys.argv[2])
rng = random.Random(seed)
fails = []
cnt = {}
def inc(k, v=1): cnt[k] = cnt.get(k, 0) + v
def fail(*a):
    fails.append(a)
    if len(fails) < 20: print("FAIL", *a)

def frac(y): return y - math.floor(y)
def dist(y): f = frac(y); return min(f, 1 - f)

# paper side
def Fk(m, X, k): return X * Fr(k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
def phi(m, X, k): return frac(Fk(m, X, k) / m)
def Zp(m, X, k): return math.floor((m + 1) * phi(m, X, k))
# Lean side (python // and % are floor division; every divisor below is positive, = Lean's Int.ediv/emod)
def scale(m): return 2 * m ** 3
def phase(m, X, k): return X * (m * m * k * (k - 1) + 2 * m * k + 2)
def raw(m, X, k): return (m + 1) * phase(m, X, k)
def digit(m, X, k): return (raw(m, X, k) // scale(m)) % (m + 1)
def drift(m, D, tau): return (m + 1) * (2 * m * D * tau)
def left(s, q, D, j): return (s - j * q * D) // 2
def right(s, q, D, j): return (s + j * q * D) // 2
def parity(s, q, D, t): return s % 2 == 0 or (s % 2 == 1 and (q * D) % 2 == 1 and t % 2 == 0)
def halfTerm(m, q, D, z, tau, s, t, n, p): return (m + 1) * n * (z * D * (s - 1 - p * q * D) + t) - n * p * tau * q * D * D
def omegaNum(m, q, D, tau, n, p): return m * m * n * p * tau * q * D * D
def far(T, C, R):  # forall z: R <= |C + T z|
    r = C % T
    return R <= min(r, T - r)

def divisors(m):
    ds = []; i = 1
    while i * i <= m:
        if m % i == 0: ds += [i, m // i]
        i += 1
    return sorted(set(ds))

def solve(a, c, M):  # all y mod M with a*y = c (mod M): (y0, step) or None
    g = math.gcd(a, M)
    if c % g: return None
    a2, c2, M2 = a // g, c // g, M // g
    if M2 == 1: return (0, 1)
    return ((c2 * pow(a2 % M2, -1, M2)) % M2, M2)

# 0. dictionary: Lean digit = paper Z, and Z against the actual b-adic expansions ([X5.1]) for small m
for m in range(2, 40):
    b = m + 1
    for x in range(1, m):
        X = x ** 3
        for k in range(-12, 12):
            if digit(m, X, k) != Zp(m, X, k): fail("dict", m, x, k)
            inc("dict")
        for j in range(0, 10):  # digit j >= 1 after the point of (x/m)^3 = Z(j-1)
            hd = (b ** j * X // m ** 3) % b
            if j >= 1 and hd != Zp(m, X, j - 1): fail("high", m, x, j)
            M = b ** (j + 1)  # low digit j of -X/m^3 (b-adic) = Z(-j-1)
            ld = ((-X * pow(m ** 3, -1, M)) % M) // b ** j
            if ld != Zp(m, X, -j - 1): fail("low", m, x, j)
            inc("expansion")

def one_wall(m, X, q, tau, z, D, s, typ, pairs, paper=True):
    b = m + 1; N = m // D; T = scale(m); delta = drift(m, D, tau)
    E = tau * (s - 1) + 2 * z
    assert E % N == 0; t = E // N
    assert parity(s, q, D, t)
    if paper:
        assert (typ == "I") == (s % 2 == 0)
        eps = Fr(D * abs(tau) * b, m * m); sg = 1 if tau > 0 else -1
    for (i, j) in pairs:
        # Lemma 1 / pair / pair_raw, for both multipliers
        for jj in (i, j):
            km, kp = left(s, q, D, jj), right(s, q, D, jj)
            if 2 * km != s - jj * q * D or kp != km + jj * q * D: fail("indices", m, s, jj)
            if (phase(m, X, kp) - phase(m, X, km) - jj * 2 * m * D * tau) % T: fail("pair", m, X, q, tau, D, s, jj)
            if (raw(m, X, kp) - raw(m, X, km) - jj * delta) % (T * (m + 1)): fail("pair_raw", m, s, jj)
            ne = digit(m, X, km) != digit(m, X, kp)
            a = raw(m, X, km) % T; v = jj * delta
            if ne and not ((v < 0 or T - v <= a) and (v > 0 or a < -v)): fail("miss", m, s, jj)
            if paper:
                if dist(phi(m, X, kp) - phi(m, X, km) - Fr(jj * D * tau, m * m)) != 0: fail("L1", m, s, jj)
                if jj >= 1 and jj * eps < 1 and Zp(m, X, km) != Zp(m, X, kp):
                    u = (m + 1) * phi(m, X, km)
                    ok = frac(u) >= 1 - jj * eps if tau > 0 else frac(u) < jj * eps
                    if not ok: fail("L2", m, s, jj)
                    inc("L2 misses")
                inc("L1")
        n, p = (j - i) // 2, (i + j) // 2
        k1, k2 = left(s, q, D, i), left(s, q, D, j)
        H = halfTerm(m, q, D, z, tau, s, t, n, p); W = omegaNum(m, q, D, tau, n, p)
        if raw(m, X, k1) - raw(m, X, k2) != m ** 3 * H - W + n * delta: fail("left_difference", m, s, i, j)
        if (n % 2 == 0 or (s % 2 == 1 and p % 2 == 0)) and H % 2: fail("even_halfTerm", m, s, i, j)
        critL = far(T, W - m ** 3 * H, p * abs(delta))
        coll = digit(m, X, k1) == digit(m, X, right(s, q, D, i)) or digit(m, X, k2) == digit(m, X, right(s, q, D, j))
        if critL and not coll: fail("criterion", m, X, q, tau, D, s, i, j)
        if paper:
            Om = Fr(n * p * tau * q * D, 2 * N)
            u1 = (m + 1) * phi(m, X, k1); u2 = (m + 1) * phi(m, X, k2)
            if dist(u1 - u2 - (Fr(H, 2) - Om + n * sg * eps)) != 0: fail("L3", m, s, i, j)
            if Om * T != W: fail("Omega", m, s, i, j)
            crit = dist(Om - Fr(H, 2)) >= p * eps
            if crit != critL: fail("far<->norm", m, s, i, j)
            if (H % 2 == 0 and dist(Om) >= p * eps) and not crit: fail("test1", m, s, i, j)
            if dist(2 * Om) >= 2 * p * eps and not crit: fail("test2", m, s, i, j)
            if H % 2 == 0 and dist(Om) >= p * eps: inc("test1 applies")
            if dist(2 * Om) >= 2 * p * eps: inc("test2 applies")
            if dist(Om - Fr(H, 2)) == p * eps: inc("boundary equality")
            inc("walls " + typ + (" tau+" if tau > 0 else " tau-"))
            if crit:
                inc("crit " + typ + (" tau+" if tau > 0 else " tau-") + (" j2eps<1" if j * eps < 1 else " j2eps>=1"))
                c1 = Zp(m, X, k1) == Zp(m, X, right(s, q, D, i)); c2 = Zp(m, X, k2) == Zp(m, X, right(s, q, D, j))
                if not (c1 or c2): fail("Prop4", m, X, q, tau, D, s, i, j)
                if c1 != c2: inc("crit, exactly one pair collides")
            elif not coll: inc("no crit, no collision")
        inc("criterion(lean) applies" if critL else "criterion(lean) not")

def walls_of(m, q, tau, z, D, typ, cnt_max):
    N = m // D; out = []
    if typ == "I":
        sol = solve(tau, -2 * z, N)
        if sol is None: return out
        y0, st = sol
        for kk in range(0, 4 * cnt_max):
            s = y0 + 1 + kk * st + rng.choice([0, -1]) * 50 * st
            if s % 2 == 0: out.append(s)
            if len(out) >= cnt_max: break
    else:
        if (q * D) % 2 == 0: return out
        sol = solve(tau, -2 * z, 2 * N)
        if sol is None: return out
        y0, st = sol
        for kk in range(0, 4 * cnt_max):
            s = y0 + 1 + kk * st - 20 * st
            if s % 2 == 1: out.append(s)
            if len(out) >= cnt_max: break
    return out

def pairsfor(s, small=False):
    par = s % 2
    js = [j for j in range(0 if small else 1, 13) if j % 2 == par]
    return [(i, j) for i in js for j in js if i < j]

# 1. paper cases: random m (small and up to 10^12), digits, relations, divisors, both types and both signs
for _ in range(NC):
    m = rng.choice([rng.randint(2, 400), rng.randint(400, 10 ** 5), rng.randint(10 ** 5, 10 ** 12)])
    x = rng.randint(1, m - 1); X = x ** 3; q = rng.randint(1, 5)
    r = (q * X) % m
    if r == 0: continue
    tau = rng.choice([r, r - m]) if m < 10 ** 4 else rng.choice([r, r - m])
    z = (q * X - tau) // m
    ds = divisors(m) if m < 10 ** 9 else [1, m] + [d for d in (2, 3, 4, 6, 8, 9) if m % d == 0]
    D = rng.choice(ds)
    for typ in ("I", "H"):
        for s in walls_of(m, q, tau, z, D, typ, 3):
            one_wall(m, X, q, tau, z, D, s, typ, pairsfor(s))

# 1b. small relations |tau| (constructed), so that the criterion applies often: X = x^3 with q X = m z + tau
for _ in range(NC):
    m = rng.randint(30, 3000); x = rng.randint(1, m - 1); X = x ** 3
    for q in range(1, 4):
        r = (q * X) % m
        for tau in (r, r - m):
            if tau == 0 or abs(tau) > 60: continue
            z = (q * X - tau) // m
            for D in divisors(m):
                for typ in ("I", "H"):
                    for s in walls_of(m, q, tau, z, D, typ, 2):
                        one_wall(m, X, q, tau, z, D, s, typ, pairsfor(s))

# 2. the Lean statements in their own generality: any integer X, q, D (any sign), zeta, i, j >= 0 unordered
for _ in range(NC):
    D = rng.choice([-1, 1]) * rng.randint(1, 30); N = rng.choice([-1, 1]) * rng.randint(1, 300); m = D * N
    if m <= 0: continue
    X = rng.randint(-10 ** 6, 10 ** 6); q = rng.randint(-6, 6)
    for s in rng.sample(range(-40, 41), 6):
        zs = [z for z in range(0, 2 * abs(N)) if ((q * X - m * z) * (s - 1) + 2 * z) % N == 0
              and parity(s, q, D, ((q * X - m * z) * (s - 1) + 2 * z) // N)]
        if not zs: continue
        z = rng.choice(zs) + 2 * N * rng.randint(-50, 50)
        tau = q * X - m * z
        t = (tau * (s - 1) + 2 * z) // N
        if not parity(s, q, D, t): fail("gen", m, s); continue
        inc("lean-general type " + ("I" if s % 2 == 0 else "H"))
        par = s % 2
        js = [j for j in range(0, 9) if j % 2 == par]
        one_wall(m, X, q, tau, z, D, s, "?", [(i, j) for i in js for j in js], paper=False)
        inc("lean-general walls")

# 3. XII16 §0 item 2 / §3: b = 70, x = 7, q = 2, tau = -4, D = 1, c = 3 (s = 6)
m, x, q, tau, D, s = 69, 7, 2, -4, 1, 6
X = x ** 3; z = (q * X - tau) // m; assert q * X == m * z + tau
b = m + 1; eps = Fr(D * abs(tau) * b, m * m); T = scale(m)
for (i, j) in ((2, 4), (2, 6)):
    n, p = (j - i) // 2, (i + j) // 2; t = (tau * (s - 1) + 2 * z) // m
    H = halfTerm(m, q, D, z, tau, s, t, n, p); Om = Fr(n * p * tau * q * D, 2 * m)
    c1 = Zp(m, X, (s - i * q * D) // 2) == Zp(m, X, (s + i * q * D) // 2)
    c2 = Zp(m, X, (s - j * q * D) // 2) == Zp(m, X, (s + j * q * D) // 2)
    print("cx (%d,%d): zeta=%d t=%d H=%d ||Om-H/2||=%s p*eps=%s crit=%s pair1=%s pair2=%s far=%s" % (
        i, j, z, t, H, dist(Om - Fr(H, 2)), p * eps, dist(Om - Fr(H, 2)) >= p * eps, c1, c2,
        far(T, omegaNum(m, q, D, tau, n, p) - m ** 3 * H, p * abs(drift(m, D, tau)))))

# 4. abstract two_misses exhaustively at small T (including the equality boundary R = |C + Tz| at its minimum)
eqb = 0
for T in range(1, 11):
    for B in (1, 2, 5):
        for i in range(0, 5):
            for j in range(0, 5):
                if (j - i) % 2: continue
                n, p = (j - i) // 2, (i + j) // 2
                for dl in range(-7, 8):
                    for C in range(-2 * T, 2 * T + 1):
                        if not far(T, C, p * abs(dl)): continue
                        r = C % T
                        if p * abs(dl) == min(r, T - r): eqb += 1
                        for a in range(-T, T + 1):
                            bb = a + C - n * dl
                            for ca in (-1, 0, 1):
                                for cb in (-1, 0, 1):
                                    a2 = a + i * dl + T * B * ca; b2 = bb + j * dl + T * B * cb
                                    if not ((a // T) % B == (a2 // T) % B or (bb // T) % B == (b2 // T) % B):
                                        fail("two_misses", T, B, i, j, dl, C, a, ca, cb)
                                    inc("two_misses cases")
print("two_misses: (T,B,i,j,delta,C) with far at equality:", eqb)
for k in sorted(cnt): print("%-45s %d" % (k, cnt[k]))
print("FAILURES", len(fails))
