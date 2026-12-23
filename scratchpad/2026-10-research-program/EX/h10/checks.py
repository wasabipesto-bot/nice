"""Exact sanity checks of individual displayed identities/estimates in Section 10 of the outside paper.
Small parameters only; prime-power bases.  Run: python3 -I checks.py  (seconds)."""
from fractions import Fraction as Fr
from math import gcd, pi, cos, sin, log, sqrt
import cmath, random

random.seed(1)
def e(x):  # x float
    return cmath.exp(2j * pi * x)
def fmod(x, m):  # Fraction mod m
    return x - m * (x // m)

ok = True
def check(name, cond):
    global ok
    print(("PASS " if cond else "FAIL ") + name)
    ok = ok and cond

# ---- 1. vertical shift identities (3): s'=s+2ru/T, c'=c+3r^2u/T (mod B), h'=h+3su/T+3ru^2/T^2 (mod T)
# needs T^2 | B, B^8 | N.  Take b=2, T=2^1, B=2^2, N=2^16; also b=3, T=3, B=9, N=3^16.
for (b, t, g, L) in [(2, 1, 2, 16), (3, 1, 2, 16), (4, 1, 2, 16)]:
    T, B, N = b**t, b**g, b**L
    P = N // T
    bad = 0
    for _ in range(3000):
        n = random.randrange(N); u = random.randrange(-T + 1, T)
        r = n % (B * T)
        s = fmod(Fr(n * n, N), B); c = fmod(Fr(n**3, N), B); h = fmod(Fr(n**3, N * N), T)
        m = n + P * u
        s2 = fmod(Fr(m * m, N), B); c2 = fmod(Fr(m**3, N), B); h2 = fmod(Fr(m**3, N * N), T)
        if s2 != fmod(s + Fr(2 * r * u, T), B): bad += 1
        if c2 != fmod(c + Fr(3 * r * r * u, T), B): bad += 1
        if h2 != fmod(h + Fr(3 * u, T) * s + Fr(3 * r * u * u, T * T), T): bad += 1
    check(f"(3) vertical shift exact, b={b} T={T} B={B} N=b^{L}", bad == 0)

# ---- 2. word definitions and the twist identity of section 2
# S=floor(n^2/P) mod T^2 == floor(T s) with s=n^2/N mod T ; C, H likewise;
# e(kappa M/A) = e(kappa n^3/(N B A)) e(-kappa C/(A B T)) * (1+O(1/(BT))) for |kappa|<=A/2
for (b, t, g, L) in [(3, 1, 2, 16), (5, 1, 2, 16)]:
    T, B, N = b**t, b**g, b**L
    P, A = N // T, N // (B * B)
    bad = 0; worst = 0.0
    for _ in range(2000):
        n = random.randrange(N)
        S = (n * n // P) % (T * T); C = (n**3 // P) % (B * T); H = (B * n**3 // (N * N)) % (B * T)
        s = fmod(Fr(n * n, N), T); c = fmod(Fr(n**3, N), B); h = fmod(Fr(n**3, N * N), T)
        if S != int(T * s) or C != int(T * c) or H != int(B * h): bad += 1
        # digit content: C = cube digits L-t .. L+g-1 ; H = cube digits 2L-g .. 2L+t-1
        cube = n**3
        if C != (cube // b**(L - t)) % b**(g + t) or H != (cube // b**(2 * L - g)) % b**(g + t): bad += 1
        M = (n**3 // (N * B)) % A
        kappa = random.randrange(-(A // 2), A // 2 + 1)
        lhs = Fr(kappa * M, A)
        rhs = Fr(kappa * n**3, N * B * A) - Fr(kappa * C, A * B * T)
        d = lhs - rhs; d = d - round(d)
        worst = max(worst, abs(float(d)) * B * T)
    check(f"words S,C,H = floor of coordinates, digit ranges, b={b}", bad == 0)
    check(f"twist phase error <= 1/(2BT) (max ratio {worst:.3f}), b={b}", worst <= 0.5 + 1e-12)

# ---- 3. mixed difference of a cube: (n+a+c)^3-(n+a)^3-(n+c)^3+n^3 = 6nac+3ac(a+c)
bad = 0
for _ in range(1000):
    n, a, c = (random.randrange(-10**6, 10**6) for _ in range(3))
    if (n + a + c)**3 - (n + a)**3 - (n + c)**3 + n**3 != 6 * n * a * c + 3 * a * c * (a + c): bad += 1
check("mixed difference of a cube", bad == 0)

# ---- 4. vertical multiplier m_u = E_{r mod BT} e(3k0 u r^2/(BT) + r(2a0u/(BT)+3l0u^2/T^3))
# (a) |m_u|^2 <= 2 gcd(u,q)/q  with q = BT/gcd(3k0,BT)
# (b) m_u = 0 unless BT | u(2a0 q + 3 l0 q (B/T^2) u)
# (c) #{|u|<T : that congruence} <= 2(2T/p^ceil(e/2) + 1), d = BT/gcd(2a0q, 3l0qB/T^2, BT) = p^e
def vp(x, p):
    if x == 0: return 10**9
    k = 0
    while x % p == 0: x //= p; k += 1
    return k
for (p, f, t, g) in [(2, 1, 2, 4), (3, 1, 1, 2), (5, 1, 1, 2), (2, 2, 1, 2)]:
    b = p**f; T, B = b**t, b**g; BT = B * T
    bad_a = bad_b = bad_c = 0; tests = 0
    for _ in range(60):
        k0 = random.randrange(-3 * BT, 3 * BT); a0 = random.randrange(-3 * BT, 3 * BT)
        l0 = random.randrange(-3 * BT, 3 * BT) * random.choice([1, T, T * T])
        if random.random() < 0.3: k0 = BT // p**random.randrange(0, 3) * random.randrange(1, 4)
        q = BT // gcd(3 * k0, BT)
        dd = BT // gcd(gcd(2 * a0 * q, 3 * l0 * q * B // (T * T)), BT)
        cnt = 0
        for u in range(-T + 1, T):
            mu = sum(e((3 * k0 * u * r * r) / BT + r * (2 * a0 * u / BT + 3 * l0 * u * u / T**3)) for r in range(BT)) / BT
            tests += 1
            if abs(mu)**2 > 2 * gcd(u, q) / q + 1e-9: bad_a += 1
            cong = (u * (2 * a0 * q + 3 * l0 * q * (B // (T * T)) * u)) % BT == 0
            if not cong and abs(mu) > 1e-9: bad_b += 1
            cnt += cong
        ee = vp(dd, p)
        half = p**((ee + 1) // 2)
        if cnt > 2 * (2 * T / half + 1): bad_c += 1
    check(f"m_u bounds (a) quad-difference, p={p} b={b} BT={BT} ({tests} u-values)", bad_a == 0)
    check(f"m_u bounds (b) vanishing unless congruence, p={p} b={b}", bad_b == 0)
    check(f"m_u bounds (c) count of admissible u, p={p} b={b}", bad_c == 0)

# ---- 5. low centering: step function on Z/(BT) (period B in c, cells 1/T) centered over floor(C/T)
# has Fourier coefficient zero at every k with B | k.
for (b, t, g) in [(2, 1, 2), (3, 1, 2)]:
    T, B = b**t, b**g; BT = B * T
    F = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(BT)]
    for i in range(T):  # center: sum over m of F(i+T m) = 0
        mean = sum(F[i + T * m] for m in range(B)) / B
        for m in range(B): F[i + T * m] -= mean
    # coefficient of e(k c/B) of the step function c -> F[floor(T c)]: proportional to sum_C F(C) e(-k C/(BT)) (times the cell kernel)
    worst = max(abs(sum(F[C] * e(-k * C / BT) for C in range(BT))) for k in range(-3 * BT, 3 * BT) if k % B == 0)
    check(f"low centering kills k = 0 mod B (max {worst:.1e}), b={b}", worst < 1e-9)

# ---- 6. high centering (2): sum_l |f_l|^2 (T/l)^2 <= 16 pi^2 for |f|<=2 centered on unit intervals of [0,T)
for (B, T) in [(8, 4), (16, 8)]:
    # step function on [0,T) with B cells per unit interval, mean zero on each unit interval, |f|<=2
    vals = []
    for m in range(T):
        v = [random.uniform(-1, 1) for _ in range(B)]; mu = sum(v) / B
        vals += [x - mu for x in v]
    # exact Fourier coefficient of step function: f_l = (1/T) sum_cells val * int_cell e(-l h/T) dh
    worst = 0.0
    for l in range(1, 200):
        tot = 0j
        for idx, val in enumerate(vals):
            h0 = idx / B; h1 = (idx + 1) / B
            tot += val * (e(-l * h1 / T) - e(-l * h0 / T)) / (-2j * pi * l / T)
        fl = tot / T
        worst = max(worst, abs(fl)**2 * (T / l)**2)
    check(f"(2) high-centered |f_l|^2 <= 16 pi^2 l^2/T^2 (max ratio {worst:.3f}), B={B} T={T}", worst <= 16 * pi**2)

# ---- 7. arithmetic of Section 10 section 3 and 5
x = -.25 + 3.5 * .03 + (2.25 * 8001 + 44) * 1e-9
check(f"exponent -.25+3.5(.03)+(2.25*8001+44)e-9 = {x:.11f}", abs(x - (-.14498195375)) < 1e-12)
# support count: (BT)(BT E^60)(B^2 E^8)(BT E^8)^2 = B^6 T^4 E^84
check("support exponent of B,T,E: (1+1+2+2, 1+1+0+2, 60+8+16)=(6,4,84)", (1+1+2+2, 1+1+0+2, 60+8+16) == (6, 4, 84))
# E-exponents (T = E^8000 worst case, Y = T E^-1800, R <= E^33):
T_ = 8000; Y_ = T_ - 1800; R_ = 33
check("u=0 or v=0 weight 1/T+1/Y <= E^-6200", -Y_ <= -6200)
check("linear twisted total T^2 E^-49970 <= E^-33968 (T<=E^8001)", 2 * 8001 - 49970 <= -33968)
check("6T^2 < E^50000 and T^2 E^60 << E^50000", 2 * 8001 + 60 < 50000)
check("omitted u fraction Y E^8 R^6/T <= E^-1594", Y_ + 8 + 6 * R_ - T_ <= -1594)
check("k0 count <= E^75 (R^2 E^8 = E^74)", 2 * R_ + 8 <= 75)
check("low centering (E^2009+E^3611)/T <= E^-4389", max(1811 + 6 * R_, 1811 + 1800) - T_ <= -4389)
check("high: count E^207 >= 4R^6E^8 exponent 206", 6 * R_ + 8 <= 207)
check("high: removed mass E^12000/T^2 <= E^-4000", 12000 - 2 * T_ <= -4000)
check("high: E^1210 T/|l'v| <= E^-979 with |l'|>=E^4000, |v|>=T E^-1811", 1210 - 4000 + 1811 <= -979)
check("high: 600 - 564 = 36 > 0 (net E^-36)", 600 - 564 == 36)
# smoothing of boundary events with E as large as N^1e-9: cubic Weyl |S| <~ e^O(b) (T E^2/N)^(1/4) << E^-2
# in N-exponents with E=N^1e-9, T=E^8001: need (8001+2)/4*1e-9 + 2e-9 < 1/4
check("boundary sums at E=N^1e-9: (T E^2/N)^(1/4) E^2 = N^(-0.25+2.0e-6)", (8003 / 4 + 2) * 1e-9 < 0.25)
print("ALL PASS" if ok else "SOME FAIL")
