"""PR 24 referee A: exact small-case tests of the lemmas of c12-bridge PROOF.md (own code, stdlib only)."""
import cmath
import math
import random
from fractions import Fraction as Fr
from math import comb, gcd

random.seed(24)
fails = {}


def bad(key, info):
    fails.setdefault(key, []).append(info)


def digits(x, b, length):
    out = []
    for _ in range(length):
        out.append(x % b)
        x //= b
    assert x == 0
    return out


def Zcoeffs(a, c, u, v, b, p):
    L = u + v
    # (a T + (c-a) S - c)^p with T = b^L, S = b^v : collect exponents
    Z = {}
    for i in range(p + 1):
        for j in range(p + 1 - i):
            k = p - i - j
            coef = math.factorial(p) // (math.factorial(i) * math.factorial(j) * math.factorial(k))
            val = coef * a**i * (c - a) ** j * (-c) ** k
            e = i * L + j * v
            Z[e] = Z.get(e, 0) + val
    return Z


def intervals(u, v, p):
    L = u + v
    pts = sorted({i * L + j * v for i in range(p + 1) for j in range(p + 1 - i)})
    return [(pts[t], pts[t + 1]) for t in range(len(pts) - 1)]


def Fp(Z, i, p, m):
    X = sum(z for e, z in Z.items() if e > i)
    W = sum(e * z for e, z in Z.items() if e > i)
    if p == 2:
        return X, Fr(X, m) + W - (i + 1) * X
    P = sum(z * comb(e - i - 1, 2) for e, z in Z.items() if e > i)
    return X, P + Fr(W - (i + 1) * X, m) + Fr(X, m * m)


def frac(x):
    return x - math.floor(x)


# ---------- 1. model test, end values, X1/X7, short-regime groups ----------
nmodel = nzero = 0
for _ in range(1500):
    b = random.randint(11, 80)
    m = b - 1
    L = -(-b // 5)
    u = random.randint(1, L - 1)
    v = L - u
    a = random.randint(1, m)
    c = random.choice([0, m, a, random.randint(0, m)])
    n = sum(c * b**i for i in range(v)) + sum(a * b**i for i in range(v, L))
    for p in (2, 3):
        Z = Zcoeffs(a, c, u, v, b, p)
        assert sum(Z.values()) == 0
        assert sum(z * b**e for e, z in Z.items()) == (m * n) ** p
        dg = digits(n**p, b, p * L)
        ivs = intervals(u, v, p)
        for lo, hi in ivs:
            for i in range(lo + p + 1, hi):
                X, F = Fp(Z, i, p, m)
                ph = frac(F / m)
                d = math.floor(b * ph)
                nmodel += 1
                if ph == 0:
                    nzero += 1
                    if dg[i] not in (0, m):
                        bad("phase-zero digit not 0/m", (b, a, c, u, v, p, i))
                elif d != dg[i]:
                    bad("model digit", (b, a, c, u, v, p, i, d, dg[i]))
        # end values of X
        top = Fp(Z, p * L - 1, p, m)[0]
        bot = Fp(Z, 0, p, m)[0]
        if top != a**p or bot != (-c**2 if p == 2 else c**3):
            bad("end values", (b, a, c, u, v, p, top, bot))
        if p == 3:
            w = min(u, v)
            if Fp(Z, v, 3, m)[0] != c * c * (3 * a - 2 * c):
                bad("X1", (b, a, c, u, v))
            if Fp(Z, 2 * L + v - w, 3, m)[0] != a * a * (3 * c - 2 * a):
                bad("X7", (b, a, c, u, v))
            # X1 interval is [v, v+w): next junction after v
            nxt = min(e for lo_, e in ivs if lo_ == v)
            if nxt != v + w:
                bad("X1 interval end", (b, u, v, nxt))
            lo7 = max(lo_ for lo_, e in ivs if e == 2 * L + v)
            if lo7 != 2 * L + v - w:
                bad("X7 interval start", (b, u, v, lo7))
            # short regime groups: if 3w < L, gaps between groups have X = x^3, -2x^3, x^3
            if 3 * w < L:
                x = a if v == w else c
                if v == w:
                    gaps = [(3 * v, L), (L + 2 * v, 2 * L), (2 * L + v, 3 * L)]
                else:
                    gaps = [(0, L - u), (L, 2 * L - 2 * u), (2 * L, 3 * L - 3 * u)]
                for (g0, g1), want in zip(gaps, (x**3, -2 * x**3, x**3)):
                    for i in range(g0, g1):
                        if Fp(Z, i, 3, m)[0] != want:
                            bad("short-regime gap X", (b, a, c, u, v, i))
                            break
print(f"model positions tested {nmodel}, phase-zero {nzero}")

# ---------- 2. inequality (5) and |S_j| <= r/|E| on real cube intervals ----------
n5 = nE = 0
worst5 = 0.0
worstE = 0.0
for _ in range(40):
    b = random.randint(11, 41)
    m = b - 1
    L = -(-b // 5)
    u = random.randint(1, L - 1)
    v = L - u
    a = random.randint(1, m)
    c = random.randint(0, m)
    Z = Zcoeffs(a, c, u, v, b, 3)
    M = m**3
    L0 = 10 + math.log2(b)
    for lo, hi in intervals(u, v, 3):
        pos = list(range(lo + 4, hi))
        N = len(pos)
        if N == 0:
            continue
        X = Fp(Z, pos[0], 3, m)[0]
        phis = [Fp(Z, i, 3, m)[1] / m for i in pos]  # exact Fractions, M*phi integral
        assert all((M * ph).denominator == 1 for ph in phis)
        Mphi = [int(M * ph) for ph in phis]
        rho = N / b
        for h in range(-(b // 2) + (1 if b % 2 == 0 else 0), b // 2 + 1):
            if h == 0:
                continue
            for j in list(range(-6, 7)) + [random.randint(-M // 2, M // 2) for _ in range(3)]:
                nu = h + j * b
                S = sum(cmath.exp(2j * math.pi * ((nu * t) % M) / M) for t in Mphi) / b
                dj = m // gcd(nu * X, m)
                bound = 2 * rho**2 / dj + 5 * L0 / m
                n5 += 1
                worst5 = max(worst5, abs(S) ** 2 / bound)
                if abs(S) ** 2 > bound + 1e-12:
                    bad("(5)", (b, a, c, u, v, lo, h, j))
                z = Fr(nu, m)
                p_, r_ = z.numerator, z.denominator
                assert (r_ * h + p_) % b == 0
                E = (2 * p_ * X) % m
                if E > m // 2:
                    E -= m
                if E != 0:
                    nE += 1
                    rat = abs(S) / (r_ / abs(E))
                    worstE = max(worstE, rat)
                    if abs(S) > r_ / abs(E) + 1e-12:
                        bad("|S_j|<=r/|E|", (b, a, c, u, v, lo, h, j))
print(f"(5) tested {n5}, worst |S|^2/bound {worst5:.4f};  |S|<=r/|E| tested {nE}, worst ratio {worstE:.4f}")

# ---------- 3. Weyl-sum bound (5) on adversarial quadratics: long N = m, tiny d ----------
n5b = 0
w5b = 0.0
for m in range(10, 120):
    b = m + 1
    L0 = 10 + math.log2(b)
    for _ in range(6):
        al = Fr(random.randint(0, m - 1), m)  # second difference nu X / m
        be = Fr(random.randint(0, m * m), m * m)
        N = random.choice([m, m // 2, random.randint(1, m)])
        S = sum(cmath.exp(2j * math.pi * float(frac(al * comb(i, 2) + be * i))) for i in range(N)) / b
        d = al.denominator
        bound = 2 * (N / b) ** 2 / d + 5 * L0 / m
        n5b += 1
        w5b = max(w5b, abs(S) ** 2 / bound)
        if abs(S) ** 2 > bound + 1e-12:
            bad("(5) generic", (m, al, be, N))
print(f"(5) generic quadratics tested {n5b}, worst ratio {w5b:.4f}")

# ---------- 4. spacing: q | d_j d_j' (j-j') ; and d_j = q/gcd(h+j,q) ----------
ns = 0
for _ in range(3000):
    m = random.randint(2, 400)
    b = m + 1
    X = random.randint(-10**6, 10**6) or 1
    g = gcd(X, m)
    q = m // g
    h = random.randint(-(b // 2), b // 2) or 1
    j1, j2 = random.sample(range(-5000, 5000), 2)
    d1 = m // gcd((h + j1 * b) * X, m)
    d2 = m // gcd((h + j2 * b) * X, m)
    ns += 1
    if d1 != q // gcd(h + j1, q):
        bad("d_j formula", (m, X, h, j1))
    if (d1 * d2 * (j1 - j2)) % q:
        bad("spacing", (m, X, h, j1, j2))
print(f"spacing tested {ns}")

# ---------- 5. gcd(y^3,m)^2 | gcd(y^2,m)^3 ----------
for _ in range(20000):
    m = random.randint(1, 10**6)
    y = random.randint(0, 10**6)
    if (gcd(y**2, m) ** 3) % (gcd(y**3, m) ** 2):
        bad("gcd power", (m, y))

# ---------- 6. (9) and linear factor, random integers ----------
for _ in range(20000):
    m = random.randint(2, 10**6)
    a, c = random.randint(0, m), random.randint(0, m)
    q, r = random.randint(1, 10**4), random.randint(1, 10**4)
    U, V, K = (q * a**3) % m, (q * c**3) % m, (r * (3 * a * c * c - 2 * c**3)) % m
    U -= random.randint(0, 3) * m
    V += random.randint(0, 3) * m
    C = q * K + 2 * r * V
    D = 9 * q * r * r * V
    lhs = [D * a**3, D * a * a * c, D * a * c * c, D * c**3]
    rhs = [9 * r * r * V * U, C * C, 3 * r * V * C, 9 * r * r * V * V]
    if any((x - y) % m for x, y in zip(lhs, rhs)):
        bad("(9)", (m, a, c, q, r))
    if (27 * U - 8 * V) % gcd(3 * a - 2 * c, m):
        bad("linear factor", (m, a, c))

# ---------- 7. anchor cancellation: block N_i=(B+s i) mod m, h0/m = p/r, r | m, r not | s ----------
na = 0
for _ in range(3000):
    m = random.randint(10, 3000)
    s = random.randint(1, m - 1)
    divs = [d for d in range(2, m + 1) if m % d == 0 and s % d]
    if not divs:
        continue
    r = random.choice(divs)
    p = random.choice([k for k in range(-r, r) if k and gcd(k, r) == 1])
    B = random.randint(0, m - 1)
    N = random.randint(1, m)
    S = abs(sum(cmath.exp(2j * math.pi * p * ((B + s * i) % m) / r) for i in range(N)))
    na += 1
    if S > r + 1e-9:
        bad("anchor leftover", (m, s, r, p, N, S))
print(f"anchor tested {na}")

# ---------- 8. length lemma: digits(n^2)+digits(n^3) in [5l-3, 5l] ----------
for _ in range(20000):
    b = random.randint(2, 200)
    l = random.randint(1, 12)
    n = random.randint(b ** (l - 1), b**l - 1)

    def nd(x):
        k = 0
        while x:
            x //= b
            k += 1
        return k
    T = nd(n * n) + nd(n**3)
    if not (5 * l - 3 <= T <= 5 * l):
        bad("length", (b, l, n, T))
    if T == b and l != -(-b // 5):
        bad("length->L", (b, l, n))

print("FAILURES:", {k: (len(v), v[:3]) for k, v in fails.items()} if fails else "none")
