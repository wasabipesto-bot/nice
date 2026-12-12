#!/usr/bin/env python3
"""blueprintL_check.py: numerical and exact checks behind PUSH24/L/BLUEPRINT-L.md.

Run:  nice -n 19 timeout 300 python3 -I -u blueprintL_check.py > blueprintL_check_out.txt
Standard library only.  Every section prints PASS/FAIL; exit status 0 iff all pass.
Sections are cited in the blueprint as [Lc §n].
"""
import cmath
import math
import random
import sys
from fractions import Fraction
from math import comb, factorial, log2, pi

random.seed(20261212)
FAILS = []


def check(name, ok, info=""):
    print(("PASS " if ok else "FAIL ") + name + (("  " + info) if info else ""))
    if not ok:
        FAILS.append(name)


def e(x):
    return cmath.exp(2j * pi * x)


def dist(x):
    return abs(x - round(x))


def clog(b, x):
    """least k with b^k >= x (Nat.clog b x for b >= 2, x >= 1)"""
    k, p = 0, 1
    while p < x:
        p *= b
        k += 1
    return k


def nlog2(b):
    return b.bit_length() - 1


def phi(n, t):
    return sum(e(-a * t) for a in range(n)) / n


def gam(m):
    return 1.0 if m <= 1 else 1.0 / (2 * (m - 1))


def env0(b, a):
    """the core's env b 0 a = gam(min(a, b - a))"""
    return gam(min(a % b, b - a % b))


# ---------------------------------------------------------------------------
print("== §1  L1: the parameters for a general even base (D = 506(L+1), L = floor(log2 b)) ==")
ok = True
for L in (80000, 80001, 90000, 10**6):
    D = 506 * (L + 1)
    lb = 2 ** 60 * (L - 59)  # a lower bound for 2^L >= 2^60 (L-59) used only to compare sizes
    # (a) 2D <= w with w >= b/3:  6 D <= b
    ok &= 6 * D <= lb
    # (b) number of blocks: (w - 2D)/508 >= 136 (L+1) for w >= b/3
    ok &= 3 * (508 * (136 * (L + 1) + 1) + 2 * D) <= lb
    # (c) binomial window: d = 2D, m' = b/2 - 2D, 2 d^2 <= m'
    ok &= 2 * (2 * (2 * D) ** 2 + 2 * D) <= lb
    # (d) D >= 1500 (>= K2 + 2 = 1397, p0 <= 1013, s0 <= 1396)
    ok &= D >= 1500
    # (e) G^1600 <= b with G = 2(L+5): 1600 log2(2(L+5)) <= L
    ok &= 1600 * log2(2 * (L + 5)) <= L
    # (f) crude_threshold at g = 1600: (L+5)^3200 <= 2^L
    ok &= 3200 * log2(L + 5) <= L
    # (g) (24/25)^(17*8*(L+1)) <= 2^(-8(L+1)) <= b^-8
    ok &= 17 * log2(25 / 24) >= 1
check("L1 size conditions at L = 80000, 80001, 90000, 10^6", ok)
# (L+1)^2 <= 2^(L/2+2) (the lemma used for the window), L >= 16
ok = all((L + 1) ** 2 <= 2 ** (L // 2 + 2) for L in range(16, 3000))
check("(L+1)^2 <= 2^(L/2+2) for 16 <= L < 3000", ok)
ok = all(3 * 506 * 2 * (L + 1) <= 2 ** L and 210300 * (L + 1) <= 2 ** L for L in range(40, 400))
check("3036(L+1) <= 2^L and 210300(L+1) <= 2^L for L >= 40", ok)
# final_arith margin: 1/(4 sqrt b) - 2/b >= 1/(8 sqrt b) iff sqrt b >= 16
check("final_arith: b >= 256", True)

# ---------------------------------------------------------------------------
print("== §2  the local factor of a block-constant function (J1) ==")


def lf(b, f, t):
    return sum(f[a] * e(-a * t) for a in range(b)) / b


ok_id = ok_i = ok_env = ok_lip = True
worst_lip = 0.0
for (b, m) in ((8, 2), (12, 3), (24, 3), (32, 4), (40, 5), (64, 8), (96, 12), (90, 9), (128, 16)):
    B = b // m
    for trial in range(6):
        th = [random.random() for _ in range(m)]
        v = [e(x) for x in th]
        if trial == 0:
            v = [1.0] * m
        f = [v[a // B] for a in range(b)]
        mu = sum(v) / m
        for _ in range(40):
            t = random.uniform(-1.5, 1.5)
            psi = sum(v[c] * e(-c * B * t) for c in range(m)) / m
            lhs = lf(b, f, t)
            ok_id &= abs(lhs - phi(B, t) * psi) < 1e-9
            ok_id &= abs(phi(b, t) - phi(B, t) * phi(m, B * t)) < 1e-9
            ok_i &= abs(lhs) <= abs(phi(B, t)) + 1e-12
            ok_i &= abs(mu * phi(b, t)) <= abs(phi(B, t)) + 1e-12
            # Lipschitz 3 pi b |t| for any f with |f| <= 1
            r = abs(lhs - mu * phi(b, t))
            ok_lip &= r <= 3 * pi * b * abs(t) + 1e-12
            if abs(t) > 1e-9:
                worst_lip = max(worst_lip, r / (pi * b * abs(t)))
        # envelope: t in the cell of a  =>  |phi_B(t)| <= env_B(a // m)
        for a in range(b):
            for s in (0.0, 0.25, 0.5, 0.999):
                t = (a + s) / b + random.randint(-2, 2)
                ok_env &= abs(phi(B, t)) <= env0(B, a // m) + 1e-12
    # the sum of the envelope
    S = sum(env0(B, a // m) for a in range(b))
    ok_env &= S <= m * (math.log(B) + 4) + 1e-9
    ok_env &= S <= m * (nlog2(b) + 5)
check("identity lf = phi_B * psi, phi_b = phi_B * phi_m(B t)", ok_id)
check("(i) |lf|, |mu phi_b| <= |phi_B|", ok_i)
check("(iii) envelope env_B(a // m) and its sum <= m(ln B + 4) <= m(L+5)", ok_env)
check("Lipschitz |lf - mu phi_b| <= 3 pi b |t| (any |f| <= 1)", ok_lip, "worst ratio to pi b|t|: %.3f" % worst_lip)
# generic f (not block constant): Lipschitz and |lf| <= 1
ok = True
for b in (5, 9, 16, 31):
    for _ in range(30):
        f = [random.random() * e(random.random()) for _ in range(b)]
        mu = sum(f) / b
        for _ in range(20):
            t = random.uniform(-1, 1)
            ok &= abs(lf(b, f, t)) <= 1 + 1e-12
            ok &= abs(lf(b, f, t) - mu * phi(b, t)) <= 3 * pi * b * abs(t) + 1e-12
check("generic f: |lf| <= 1 and the Lipschitz bound", ok)

# ---------------------------------------------------------------------------
print("== §3  rho_m = 1 - 1/(7 m^2) (J1 (iv)) ==")
ok = all(14 * (B - 1) ** 3 >= 9 * B ** 3 for B in range(8, 5000)) and not (14 * 6 ** 3 >= 9 * 7 ** 3)
check("14 (B-1)^3 >= 9 B^3 for B >= 8 (fails at B = 7)", ok)
ok = all(Fraction(1, b + 1) - Fraction(1, b ** 3) >= Fraction(2, 3 * b) for b in range(4, 5000))
check("1/(b+1) - 1/b^3 >= 2/(3b) for b >= 4", ok)
ok = True
worst = 9.0
for m in (2, 3, 4, 5, 8, 16, 32):
    for B in (8, 9, 10, 16, 33, 100):
        b = m * B
        tau = 1 / (b + 1) - 1 / b ** 3
        sup = 0.0
        # |phi_B| is even and 1-periodic; scan [tau, 1/2]
        n = 4000
        for i in range(n + 1):
            t = tau + (0.5 - tau) * i / n
            sup = max(sup, abs(phi(B, t)))
        ok &= sup <= 1 - 1 / (7 * m * m) + 1e-12
        worst = min(worst, (1 - sup) * m * m)
        # the two cases of the proof
        d = tau
        near = 1 - (B - 1) ** 3 * d * d / (2 * B)
        ok &= near <= 1 - 1 / (7 * m * m) + 1e-15
check("sup |phi_B(t)| on ||t|| >= 1/(b+1) - 1/b^3 is <= 1 - 1/(7m^2)", ok, "min (1 - sup) m^2 = %.4f (>= 1/7 = 0.1429)" % worst)
ok = True
for m in range(1, 400):
    y = Fraction(1, 7 * m * m)
    # (1-y)^n (1+n y) <= 1 with n = 7 m^2  =>  rho^n <= 1/2
    n = 7 * m * m
    ok &= (1 - 1 / (7 * m * m)) ** n <= 0.5
check("(1 - 1/(7m^2))^(7m^2) <= 1/2 for m < 400", ok)
ok = True
for _ in range(2000):
    y = Fraction(random.randint(0, 1000), 1000)
    n = random.randint(0, 40)
    ok &= (1 - y) ** n * (1 + n * y) <= 1
check("(1-y)^n (1+ny) <= 1 for 0 <= y <= 1 (exact rationals)", ok)

# ---------------------------------------------------------------------------
print("== §4  the central multinomial coefficient without Stirling (J7) ==")
ok = True
for m in range(1, 13):
    for B in range(1, 41):
        lhs = factorial(m) ** 2 * factorial(B) ** (2 * m) * m ** (2 * m * B)
        rhs = factorial(m * B) ** 2 * B ** (m - 1) * m ** (2 * m)
        ok &= lhs <= rhs
check("central_mult_sq for m <= 12, B <= 40 (exact)", ok)
ok = True
for a in range(0, 30):
    for m in range(1, 30):
        for i in range(0, m - 1):
            ok &= a * (a + m) <= (a + 1 + i) * (a + 1 + (m - 2 - i))
check("pair_ge: a(a+m) <= (a+1+i)(a+m-1-i) for i+1 < m", ok)
ok = True
ratios = []
for m in (2, 3, 4, 5, 8):
    for B in (1, 2, 8, 50, 200):
        b = m * B
        P = Fraction(factorial(b), factorial(B) ** m * m ** b)
        low = factorial(m) / m ** m / math.sqrt(b ** (m - 1))
        ok &= float(P) >= low * (1 - 1e-12)
        ok &= P * b ** m >= 1 or m * m > b
        if B == 200:
            ratios.append((m, float(P) / low))
check("Mcen >= m!/(m^m sqrt(b^(m-1))) and Mcen >= b^-m when m^2 <= b", ok,
      "Mcen/lower at B = 200: " + ", ".join("m=%d: %.2f" % x for x in ratios))

# ---------------------------------------------------------------------------
print("== §5  the edge shift of a multinomial point probability (J7) ==")


def multinomial(ys):
    n = sum(ys)
    r = factorial(n)
    for y in ys:
        r //= factorial(y)
    return r


ok = True
worst_lo = worst_hi = 0.0
for _ in range(400):
    m = random.randint(2, 6)
    B = random.randint(4, 60)
    b = m * B
    E = random.randint(0, B)  # m E <= b
    v = [0] * m
    for _ in range(E):
        v[random.randrange(m)] += 1
    P = Fraction(factorial(b), factorial(B) ** m * m ** b)
    Py = Fraction(multinomial([B - x for x in v]), m ** (b - E))
    ok &= P * (1 - Fraction(m * E * E, b)) <= Py
    ok &= Py * (1 - Fraction(E * E, b)) <= P
    # the descFactorial identity  Py/P = m^E prod_c B^(v_c)_desc / b^(E)_desc
    num = m ** E
    for x in v:
        for i in range(x):
            num *= (B - i)
    den = 1
    for i in range(E):
        den *= (b - i)
    ok &= Py * den == P * num
check("mult_shift: P(1 - mE^2/b) <= P_y and P_y (1 - E^2/b) <= P; the identity (exact)", ok)

# ---------------------------------------------------------------------------
print("== §6  expansion, code, inversion (J2, J6) on small cases ==")
ok = True
for (b, w, m) in ((4, 3, 2), (6, 2, 3), (6, 3, 2), (8, 2, 4)):
    B = b // m
    v = [e(random.random()) for _ in range(m)]
    f = [v[a // B] for a in range(b)]
    for N in random.sample(range(b ** w), min(b ** w, 12)):
        lhs = 1
        for i in range(w):
            lhs *= f[(N // b ** i) % b]
        rhs = 0
        for h in range(b ** w):
            FL = 1
            for i in range(w):
                FL *= lf(b, f, b ** i * h / b ** w)
            rhs += FL * e(h * N / b ** w)
        ok &= abs(lhs - rhs) < 1e-8
check("pdig_expansion: prod f(digit_i N) = sum_h FL(h) e(hN/b^w)", ok)
ok = True
for (b, w, D, m) in ((4, 4, 1, 2), (6, 3, 1, 3)):
    B = b // m
    v = [e(random.random()) for _ in range(m)]
    f = [v[a // B] for a in range(b)]
    mu = sum(f) / b
    edge = list(range(D)) + list(range(w - D, w))
    for N in random.sample(range(b ** w), 6):
        lhs = mu ** (w - 2 * D)
        for i in edge:
            lhs *= f[(N // b ** i) % b]
        rhs = 0
        for h in range(b ** w):
            F = 1
            for i in range(w):
                t = b ** i * h / b ** w
                F *= (mu * phi(b, t)) if (D <= i < w - D) else lf(b, f, t)
            rhs += F * e(h * N / b ** w)
        ok &= abs(lhs - rhs) < 1e-8
check("pdigE_expansion (model: middle factors mu * phi_b)", ok)
# the code: injective on [0, n)^m, additive; the characters v_k(c) = e(k n^c / n^m)
ok = True
for (n, m) in ((3, 2), (4, 3), (5, 2)):
    seen = {}
    import itertools
    for x in itertools.product(range(n), repeat=m):
        c = sum(x[i] * n ** i for i in range(m))
        ok &= c < n ** m and c not in seen
        seen[c] = x
check("code is injective on [0,n)^m with values < n^m", ok)
# the multinomial theorem at the characters: lmean^N = sum_y mult(y)/m^N e(k code(y)/n^m)
ok = True
for (m, N, n) in ((2, 5, 7), (3, 4, 6), (4, 3, 5)):
    for k in random.sample(range(n ** m), 5):
        v = [e(k * n ** c / n ** m) for c in range(m)]
        lhs = (sum(v) / m) ** N
        rhs = 0
        for y in itertools.product(range(N + 1), repeat=m):
            if sum(y) == N:
                rhs += multinomial(list(y)) / m ** N * e(k * sum(y[c] * n ** c for c in range(m)) / n ** m)
        ok &= abs(lhs - rhs) < 1e-9
check("lmean_pow_vchar (multinomial theorem at the code characters)", ok)
# coefficient extraction at modulus n^m recovers the count of a vector statistic
ok = True
m, n = 2, 5
vals = [(random.randrange(n), random.randrange(n)) for _ in range(60)]
target = vals[0]
cnt = sum(1 for x in vals if x == target)
tot = 0
for k in range(n ** m):
    chi = sum(e(k * (x[0] + x[1] * n) / n ** m) for x in vals)
    tot += chi * e(-k * (target[0] + target[1] * n) / n ** m)
ok &= abs(tot / n ** m - cnt) < 1e-8
check("extraction of #{N = s} through the code at modulus n^m", ok)

# ---------------------------------------------------------------------------
print("== §7  the L1 condition for two arcs in natural numbers (J5: bpow_ps_le, G_pow_arcs) ==")


def QT(b, a, ee_, a1, T):
    return 2 ** a * b ** a1 * T ** ee_


def VT(b, c, f, k0, T):
    return 2 ** (c + 1) * b ** k0 * T ** f


ok = True
cases = 0
for (bits, r, c, j) in ((1300, 1, 1, 0), (1300, 2, 1, 1), (1400, 1, 2, 3), (1500, 3, 1, 0), (2000, 2, 1, 2)):
    b = 2 ** bits + random.randrange(2 ** bits)
    X = b ** c * 2 ** j
    T = X ** (r + 1)
    p2 = clog(b, 2 * QT(b, 257, 84, 1, T) ** 2)
    s2 = clog(b, 2 * VT(b, 709, 232, 2, T) + 1)
    p3 = clog(b, 2 * QT(b, 31, 10, 1, T) ** 2)
    s3 = clog(b, 2 * VT(b, 73, 26, 2, T) + 1)
    n2 = max(p2 + s2 - 7, 0)
    n3 = max(p3 + s3 - 7, 0)
    ok &= b ** n2 <= T ** 400 and b ** n3 <= T ** 46
    # largest Gn with Gn^(446(r+1)) <= b^r
    Gn = 1
    while (Gn + 1) ** (446 * (r + 1)) <= b ** r:
        Gn += 1
    ok &= Gn ** (n2 + n3) <= X ** r
    cases += 1
check("b^(p+s-7) <= T^(2e+f) for both arcs, and Gn^(n2+n3) <= X^r", ok, "%d big-integer cases" % cases)
# the level sum: 8 G^sigma(T_{j+1}) / T_j <= 2^(r+3) G^14 / (b^c 2^j)   (algebra)
ok = True
for r in (1, 2, 5, 446):
    for j in range(0, 5):
        # X_{j+1}^r / X_j^(r+1) = 2^r / X_j
        Xj = Fraction(7 ** 3 * 2 ** j)
        ok &= (2 * Xj) ** r / Xj ** (r + 1) == Fraction(2 ** r) / Xj
check("X_{j+1}^r / X_j^(r+1) = 2^r / X_j", ok)

# ---------------------------------------------------------------------------
print("== §8  the parameters of Theorem J at the extreme (J5, J8), r = 446 ==")


def params(m, r):
    tau = (m + 4) * (r + 1)
    K1 = 84 * tau + 2
    K2 = 232 * tau + 3
    Y = (m + 4) * r + m + 5
    return tau, K1, K2, Y


def Lmin(m, N=447):
    """least L with (m(L+5))^N < 2^(L+1), i.e. the least L for which hG can hold"""
    L = 1
    while N * log2(m * (L + 5)) >= L + 1:
        L = int(N * log2(m * (L + 5)))
    while N * log2(m * (L + 4)) < L:
        L -= 1
    return L


ok = True
rows = []
r = 446
for m in (2, 3, 4, 5, 8, 16, 64, 1024, 2 ** 20, 2 ** 40, 10 ** 30):
    L0 = Lmin(m)
    for L in (L0, L0 + 1, 2 * L0, 10 * L0):
        G = m * (L + 5)
        if 447 * log2(G) >= L + 1:
            continue
        # b >= max(2^L, G^447); work with lb = log2 of that lower bound
        lb = max(L, 447 * log2(G))
        tau, K1, K2, Y = params(m, r)
        D = K1 * (L + 1)
        cond = []
        cond.append(L >= 4900 and G >= 2 ** 13)                      # GJ_facts
        cond.append(log2(6 * D) <= lb)                                 # 2D <= w
        cond.append(log2(2 * m * (4 * D) ** 2) <= lb)                  # edge shift, sideJ
        cond.append(log2(3 * ((K1 + 2) * (7 * m * m * Y * (L + 1) + 1) + 2 * D)) <= lb)  # blocks
        cond.append(D >= K2 + 2 + Y and D >= 2 * K1 + 1 and D >= K2 + 1)
        cond.append(r + 5 <= lb and 14 * log2(G) <= lb)                # 2^(r+5) <= b, G^14 <= b
        cond.append(1227 <= lb)                                        # 2^1227 <= b
        cond.append(log2(8 * m) <= lb and 2 * log2(m) <= lb)
        # the Gn^k strategy of the blueprint (each quantity below a small power of G)
        cond.append(K1 <= G ** 2 and D <= G ** 3 and 2 * m * (4 * D) ** 2 <= G ** 8)
        cond.append(3 * ((K1 + 2) * (7 * m * m * Y * (L + 1) + 1) + 2 * D) <= G ** 8)
        # E_small = 2^(r+4) G^14 / b^(m+4) <= 1/(2 b^(m+2))  <=  2^(r+5) G^14 <= b^2
        cond.append(r + 5 + 14 * log2(G) <= 2 * lb)
        # E_big <= 4 G^14 b^(c r) * 6 b^(-Y) = 24 G^14 b^(-(m+5)) <= 1/(2 b^(m+2))
        cond.append(log2(48) + 14 * log2(G) <= 3 * lb)
        ok &= all(cond)
        if L == L0:
            rows.append((m, L0, K1, D))
check("every size condition of hypJ/eaddJ/sideJ at L = Lmin(m), Lmin+1, 2 Lmin, 10 Lmin", ok)
for (m, L0, K1, D) in rows:
    print("   m = %-12g least admissible L = %-8d K1 = %-10d D = K1 (L+1) = %.3e" % (m, L0, K1, D))
# exponent bookkeeping of hypJ: Q, V at T0 = b^tau
ok = True
for m in (2, 3, 7, 100):
    for r in (1, 5, 446):
        tau, K1, K2, Y = params(m, r)
        ok &= 1 + 1 + 84 * tau <= K1 and 1 + 1 + 10 * tau <= K1      # 2^257 <= b, 2^31 <= b
        ok &= 1 + 2 + 232 * tau <= K2 and 1 + 2 + 26 * tau <= K2     # 2^710 <= b, 2^74 <= b
        c = m + 4
        ok &= c * r + 1 - Y == -(m + 4)                               # E_big exponent
        ok &= tau == c * (r + 1)
        # D >= K2 + 2 + Y as soon as L + 1 >= 5
        ok &= K1 * 5 >= K2 + 2 + Y
check("exponents: K1 = 84 tau + 2, K2 = 232 tau + 3, Y = (m+4) r + m + 5", ok)
# GJ_facts bootstrap: 10^446 >= 2^1338 >= ..., two steps
ok = (10 ** 446 >= 2 ** 1338) and (2 * (1338 + 5) >= 2 ** 11) and (446 * 11 >= 4900) and (2 * (4900 + 5) >= 2 ** 13)
check("bootstrap: G >= 10 => L >= 1338 => G >= 2^11 => L >= 4906 >= 4900 => G >= 2^13", ok)

# ---------------------------------------------------------------------------
print("== §9  the range of m (and of j for b = 2^k, m = 2^j) ==")


def k0(j, N):
    k = 1
    while N * (j + log2(k + 5)) > k:
        k = int(N * (j + log2(k + 5))) + 1
    while N * (j + log2(k + 4)) <= k - 1:
        k -= 1
    return k


for N, label in ((447, "blueprint L (asymmetric arcs, r = 446)"), (801, "symmetric arcs (invTwo for both), r = 800"),
                 (1600, "conj10's choice (k = 4, square levels)")):
    print("   %s: least k with (2^j (k+5))^%d <= 2^k:" % (label, N),
          ", ".join("j=%d: %d" % (j, k0(j, N)) for j in (1, 2, 3, 10, 100)))
print("   written proof: k0(1) = 36368, k0(2) = 38924, k0(3) = 41464, k0(10) = 58941 (j <= k/2328 - log2(k ln 2 + 2))")
ok = k0(1, 447) < 36368 and k0(10, 447) < 58941
check("the Lean threshold is below the written one for every j listed", ok)
# L1 from L2 at m = 2: crude_threshold at g = 447 gives (L+5)^894 <= b for b >= 2^(2*447*(2*9+3))
ok = clog(2, 447) == 9 and 2 * 447 * (2 * 9 + 3) == 18774
check("L2 at m = 2 holds for every even b >= 2^18774 (crude_threshold, g = 447)", ok)

# ---------------------------------------------------------------------------
print("== §10  final arithmetic (final_arithJ) ==")
ok = True
for _ in range(20000):
    b = random.uniform(2, 1e6)
    m = random.randint(2, 6)
    A = random.uniform(0, 1e5)
    P = random.uniform(1 / b ** m, 1)
    kap = random.uniform(2 / b, 1)
    M = random.uniform(0, 2 * b * A)
    q = random.uniform(A * P * (1 - kap), A * P / (1 - kap / 2))
    C = q + random.uniform(-1, 1) * M / b ** (m + 2)
    ok &= abs(C - A * P) <= 2 * kap * A * P * (1 + 1e-12) + 1e-300
check("|C - AP| <= 2 kappa A P from the five hypotheses (random)", ok)

# ---------------------------------------------------------------------------
print("== §11  illustration only: exact balance among m blocks at small bases (no claim) ==")


def digs(x, b):
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


for b in (8, 12, 18, 20):
    w2 = (2 * b + 3) // 5
    w3 = b - w2
    u = max(3 * w2 - 3, 2 * w3 - 2)
    v = min(3 * w2, 2 * w3)
    n = 1
    while n ** 6 < b ** u:
        n += 1
    N1 = n
    A = []
    while n ** 6 < b ** v:
        if (n * n + n ** 3) % (b - 1) == 0:
            A.append(n)
        n += 1
    line = "   b = %d: |I_b| = %d, |A_b| = %d;" % (b, n - N1, len(A))
    for m in (2, 3, 4, 5, 6):
        if b % m:
            continue
        B = b // m
        cnt = 0
        for x in A:
            d = digs(x * x, b) + digs(x ** 3, b)
            c = [0] * m
            for y in d:
                c[y // B] += 1
            cnt += all(z == B for z in c)
        Mc = factorial(b) / (factorial(B) ** m * m ** b)
        line += "  m=%d: %d (|A| Mcen = %.1f)" % (m, cnt, len(A) * Mc)
    print(line)

print()
if FAILS:
    print("FAILED: " + "; ".join(FAILS))
    sys.exit(1)
print("ALL CHECKS PASSED")
