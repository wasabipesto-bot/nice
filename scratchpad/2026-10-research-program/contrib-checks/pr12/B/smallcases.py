#!/usr/bin/env python3
"""Referee B, PR 12: small exact tests of the lemmas (own code, written from the mathematics)."""
import random, cmath, math
from fractions import Fraction as F
random.seed(12)

def digits(x, b):
    out = []
    while x: out.append(x % b); x //= b
    return out

def expansion(a, c, u, v, b, p):
    L = u + v
    # (a b^L + (c-a) b^v - c)^p as dict exponent->coef, expanded symbolically in b-powers
    terms = {L: a, v: c - a, 0: -c}
    poly = {0: 1}
    for _ in range(p):
        new = {}
        for e1, z1 in poly.items():
            for e2, z2 in terms.items():
                new[e1 + e2] = new.get(e1 + e2, 0) + z1 * z2
        poly = new
    return poly

def model_label(Z, k, m, b, p):
    above = [(e, z) for e, z in Z.items() if e > k]
    X = sum(z for _, z in above)
    U = sum(e * z for e, z in above)
    if p == 2:
        Fp = F(X, m) + U - (k + 1) * X
    else:
        P = sum(z * (e - k - 1) * (e - k - 2) // 2 for e, z in above)
        Fp = P + F(U - (k + 1) * X, m) + F(X, m * m)
    ph = (Fp / m) % 1
    return math.floor(b * ph), ph

# 1. digit formula (1), margins p+1 above each junction, with zero digits and equal digits
mism = zero_ok = zero_bad = tested = 0
for b in list(range(3, 41)):
    m = b - 1
    for _ in range(25):
        a = random.randint(1, m); c = random.choice([0, a, m, random.randint(0, m)])
        u = random.randint(1, 6); v = random.randint(1, 6)
        n = sum(a * b**(v + i) for i in range(u)) + sum(c * b**i for i in range(v))
        for p in (2, 3):
            Z = expansion(a, c, u, v, b, p)
            assert sum(z * b**e for e, z in Z.items()) == (m * n)**p
            junc = sorted(Z)
            dg = digits(n**p, b) + [0] * (p * (u + v) + 2)
            for k in range(p * (u + v)):
                estar = max(e for e in junc if e <= k)
                if k < estar + p + 1: continue
                lab, ph = model_label(Z, k, m, b, p)
                tested += 1
                if ph == 0:
                    if dg[k] in (0, m): zero_ok += 1
                    else: zero_bad += 1
                elif lab != dg[k]: mism += 1
print(f"[1] formula (1): {tested} positions, mismatches at nonzero phase {mism}, zero-phase ok {zero_ok} bad {zero_bad}")

# 2. X on [v, v+w) and [2L+v-w, 2L+v) from the cube expansion; also end values
bad = 0
for _ in range(3000):
    a = random.randint(-50, 50); c = random.randint(-50, 50); u = random.randint(1, 9); v = random.randint(1, 9)
    L = u + v; w = min(u, v)
    Z = expansion(a, c, u, v, 10**6, 3)  # exponents symbolic; base irrelevant
    Xat = lambda k: sum(z for e, z in Z.items() if e > k)
    junc = sorted(Z)
    # interval [v, v+w): check no junction strictly inside and X value
    if any(v < e < v + w for e in junc): bad += 1
    if Xat(v) != c * c * (3 * a - 2 * c): bad += 1
    if any(2 * L + v - w < e < 2 * L + v for e in junc): bad += 1
    if Xat(2 * L + v - w) != a * a * (3 * c - 2 * a): bad += 1
    if Xat(2 * L + v) != a**3 or Xat(0) != c**3: bad += 1
    Z2 = expansion(a, c, u, v, 10**6, 2)
    if sum(z for e, z in Z2.items() if e > 0) != -c * c or sum(z for e, z in Z2.items() if e > L + v) != a * a: bad += 1
    # sum of |coef| of every X as a form in a^3,a^2c,ac^2,c^3 <= 64: check with a,c as formal via evaluation trick
print(f"[2] X_1, X_7, end X values from the expansion: {bad} failures in 3000 random (a,c,u,v)")

# 3. lifting algebra of 5.2 mod m, exact integers
bad = 0
for _ in range(20000):
    m = random.randint(2, 10**12); a = random.randint(0, m); c = random.randint(0, m)
    q = random.randint(1, 10**4); r = random.randint(1, 10**4)
    U = q * a**3 % m; V = q * c**3 % m; K = r * (c * c * (3 * a - 2 * c)) % m
    Bp = 3 * q * r; C = q * K + 2 * r * V; D = Bp * Bp * V; Zz = 3 * r * Bp * V
    if (Bp * a * c * c - C) % m: bad += 1
    lhs = [D * a**3, D * a * a * c, D * a * c * c, D * c**3]
    rhs = [Zz * U, q * C * C, Bp * V * C, Zz * V]
    if any((x - y) % m for x, y in zip(lhs, rhs)): bad += 1
    # gcd(X_1, m) divides V^2(27U-8V)
    g = math.gcd(c * c * (3 * a - 2 * c), m)
    if (V * V * (27 * U - 8 * V)) % g: bad += 1
print(f"[3] 5.2 lifts and gcd divisibility: {bad} failures in 20000")

# 4. linear lemma: |A^(h)| <= (K*V)(h mod m) for truncated linear blocks; and l^{p*} norm
e = lambda x: cmath.exp(2j * math.pi * x)
worst_ratio = 0.0; maxnorm = 0.0; bad = 0
for _ in range(400):
    b = random.randint(3, 70); m = b - 1
    s = random.randint(0, m - 1); B0 = random.randint(0, m - 1); beta = F(random.randint(0, 999), 1000)
    g = math.gcd(s, m); M = m // g
    N = random.randint(1, M)
    labs = []
    for i in range(N):
        Ni = (B0 + s * i) % m
        lam = math.floor(beta + F(Ni, m) + beta / m)
        assert lam in (0, 1)
        labs.append(Ni + lam)
    assert len(set(labs)) == len(labs)
    dist = lambda x, Mod: min(x % Mod, (-x) % Mod)
    Kf = [6 / (1 + dist(j, m)) for j in range(m)]
    Vf = [1 / (g * (1 + dist(x * (s // g if g else 0), M))) for x in range(m)]
    conv = [sum(Kf[j] * Vf[(x - j) % m] for j in range(m)) for x in range(m)]
    tot = 0.0
    for h in range(b):
        Ah = sum(e(-h * d / b) for d in labs) / b
        tot += abs(Ah) ** 1.01
        bound = conv[h % m]
        if abs(Ah) > bound + 1e-12: bad += 1
        worst_ratio = max(worst_ratio, abs(Ah) / bound)
    maxnorm = max(maxnorm, tot ** (1 / 1.01))
print(f"[4] linear lemma domination failures {bad}; max |A^|/(K*V) {worst_ratio:.3f}; max l^1.01 norm {maxnorm:.3f} (C* = 2e6)")

# 5. inequality (4): |S|/b <= J^-1/2 + 2J/m for quadratic phases with second difference t/m, N <= m, J <= m/gcd(t,m)
bad = 0; cnt = 0
for _ in range(3000):
    b = random.randint(3, 200); m = b - 1
    t = random.randint(1, m - 1); d = m // math.gcd(t, m)
    lin = random.random(); N = random.randint(1, m); k0 = random.randint(0, 50)
    S = abs(sum(e(t * (k * (k - 1) / 2) / m + lin * k) for k in range(k0, k0 + N))) / b
    for J in range(1, d + 1):
        cnt += 1
        if S > J ** -0.5 + 2 * J / m + 1e-12: bad += 1
print(f"[5] inequality (4): {bad} failures in {cnt} (phase, J) pairs")

# 6. spacing: two j,j' with |j|<=Jw and reduced denominators < D of (h+j)/n coincide when 2 Jw D^2 < n
bad = 0
for _ in range(3000):
    n = random.randint(2, 3000); D = random.randint(1, 12); Jw = max(0, (n - 1) // (2 * D * D))
    if 2 * Jw * D * D >= n: continue
    h = random.randint(0, n - 1)
    ok = [j for j in range(-Jw, Jw + 1) if n // math.gcd(h + j, n) < D]
    if len(ok) > 1: bad += 1
print(f"[6] spacing uniqueness: {bad} failures")
