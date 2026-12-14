#!/usr/bin/env python3
"""Referee checks for BLUEPRINT-F12B §3, §5.5-5.7, §6 (independent of blueprint_check.py).
Part 1: small exact tests (fast; ivory).  Usage: python3 -I check_small.py"""
import math, cmath, random, itertools
from fractions import Fraction as F

random.seed(20261214)
fails = []
def ok(cond, msg):
    if not cond:
        fails.append(msg)
        if len(fails) < 30:
            print("FAIL", msg)

def LL(m):  # Nat.log 2 m + 1  (Nat.log 2 0 = 0)
    return (m.bit_length() - 1 if m >= 1 else 0) + 1

# ---------- Scale ----------
cnt = 0
for m in list(range(0, 5000)) + [random.randrange(1, 10**40) for _ in range(3000)]:
    L = LL(m)
    if m >= 1:
        ok(2 ** (L - 1) <= m < 2 ** L, f"LL_spec {m}")
    ok(LL(m ** 3) <= 3 * L, f"LL_cube {m}")
    cnt += 1
for m in range(0, 600):
    for m2 in range(m, 600, 7):
        ok(LL(m) <= LL(m2), f"LL_mono {m} {m2}")
H = F(0)
for n in range(0, 3001):
    if n >= 1:
        H += F(1, n)
    ok(H <= LL(n), f"harm_le {n}")
for e in range(0, 60):
    for _ in range(20):
        m = 10 ** e + random.randrange(0, 10 ** e + 1)
        ok(3 * e <= LL(m), f"LL_large_gen {e}")
print("Scale small: LL_spec/LL_cube on", cnt, "values; harm_le n<=3000 exact; LL_large_gen e<60")

# dyadic_pow at the real scale, rigorously with integers:
K = 8 * 10 ** 6
# j = floor(log2 x) >= 31 for x >= 3e9
ok((3 * 10 ** 9).bit_length() - 1 == 31, "j=31 at 3e9")
ok(32 * K <= 3 * 10 ** 9 - 1, "dyadic base j=31")
ok(33 * K <= 2 ** 32 - 1, "dyadic base j=32")
# induction step (j+2)K <= 2(j+1)K <= 2(2^j - 1) = 2^(j+1) - 2 : needs j+2 <= 2(j+1): true for j>=0
# exact small-scale twin: x^k <= 2^(x-1) for x >= x0 with the same argument, k small
for k in range(1, 8):
    # find threshold where (j+1)k <= x-1 for all x >= x0 per the argument; brute check
    for x in range(1, 3000):
        j = x.bit_length() - 1
        if (j + 1) * k <= x - 1 and all((jj + 1) * k <= 2 ** jj - 1 for jj in range(j + 1, j + 2)):
            ok(x ** k <= 2 ** (x - 1), f"dyadic twin k={k} x={x}")
# real-scale log check (independent of the dyadic argument): K*log2(x) < x-1 at x = 3e9 and
# the function x - 1 - K log2 x is increasing for x > K/ln 2
ok(K * math.log2(3e9) < 3e9 - 1 - 1e6, "dyadic log margin")
ok(K / math.log(2) < 3e9, "dyadic monotone region")
print("dyadic_pow: (j+1)K checks; K log2(3e9) =", K * math.log2(3e9), "vs 3e9")

# big_of_pow consequences: Lambda >= 3e9, T = Lambda^4
Lam = 3 * 10 ** 9
ok(Lam ** 4 >= 10 ** 36, "T >= 1e36")
ok(Lam >= 400000, "400000 L^3 <= L^4")
ok(4630 * 401 <= 2 * 10 ** 6, "H^401 exponent")
print("4630*401 =", 4630 * 401)

# ---------- Tail ----------
# spaced_sum: exhaustive over subsets of [1, Mmax]
def spaced_ok(S, D, J, M):
    return sum(F(1, j) for j in S) <= F(1, J) + F(LL(M), D)
n_sp = 0
for M in range(1, 15):
    for D in range(1, 6):
        for J in range(1, M + 1):
            elems = list(range(J + 1, M + 1))
            for r in range(0, len(elems) + 1):
                for S in itertools.combinations(elems, r):
                    if all(S[i] + D <= S[i + 1] for i in range(len(S) - 1)):
                        ok(spaced_ok(S, D, J, M), f"spaced_sum {S} {D} {J} {M}")
                        n_sp += 1
# greedy extremal sets at larger M
for M in [100, 1000, 10 ** 4, 10 ** 5]:
    for D in [1, 2, 3, 7, 50]:
        for J in [1, 2, 5, 30]:
            if J >= M: continue
            S = list(range(J + 1, M + 1, D))
            ok(spaced_ok(S, D, J, M), f"spaced_sum greedy {M} {D} {J}")
            n_sp += 1
print("spaced_sum:", n_sp, "sets exact")

def egcd(x, m):
    return math.gcd(abs(x), m)
n_dv = 0
for _ in range(60000):
    m = random.randrange(2, 200)
    X = random.randrange(-3 * m, 3 * m)
    g = egcd(X, m)
    d = random.randrange(0, 12); d2 = random.randrange(0, 12)
    h = random.randrange(-m, m); j = random.randrange(-50, 50); j2 = random.randrange(-50, 50)
    q = random.randrange(-5 * m, 5 * m)
    if (q * X) % m == 0:
        ok((g * q) % m == 0, "dvd_mul_gcd"); n_dv += 1
    nu = h + j * (m + 1)
    if (d * nu * X) % m == 0:
        ok((g * d * nu) % m == 0, "bad_den"); n_dv += 1
    if (d * (h + j * (m + 1)) * X) % m == 0 and (d * (h + j2 * (m + 1)) * X) % m == 0:
        ok((g * d * (j - j2)) % m == 0, "bad_spacing_same"); n_dv += 1
    if (d * (h + j * (m + 1)) * X) % m == 0 and (d2 * (h + j2 * (m + 1)) * X) % m == 0:
        ok((g * d * d2 * (j - j2)) % m == 0, "bad_spacing"); n_dv += 1
print("Tail divisibility: ", n_dv, "instances with hypotheses true")

# ---------- Drift ----------
def C2(k): return k * (k - 1) // 2
def qY(m, X, U, al, be, k):
    return X + m * (U - (k + 1) * X) + m * m * (al + be * k + X * C2(k))
n_cls = 0
for q in range(1, 9):
    for N in range(0, 40):
        idx = []
        for rho in range(q):
            cnt_i = (N + q - 1 - rho) // q   # N+q-1-rho >= 0 always
            idx += [rho + q * i for i in range(cnt_i)]
        ok(sorted(idx) == list(range(N)), f"sum_range_classes q={q} N={N}"); n_cls += 1
n_qy = 0
for _ in range(20000):
    m = random.randrange(2, 50); X, U, al, be = (random.randrange(-10**4, 10**4) for _ in range(4))
    r = random.randrange(0, 7); k0 = random.randrange(0, 60); i = random.randrange(0, 30)
    diff = qY(m, X, U, al, be, k0 + 2 * r * i) - qY(m, X, U, al, be, k0) + m * (2 * r * i * X)
    if r == 0:
        ok(diff == 0, "qY_class r=0")
    else:
        ok(diff % (m * m * r) == 0, "qY_class")
    n_qy += 1
print("sum_range_classes:", n_cls, "; qY_class:", n_qy)

def ee(x):
    return cmath.exp(2j * math.pi * x)
worst = 0.0; n_dr = 0
for _ in range(6000):
    m = random.randrange(2, 60)
    r = random.randrange(1, 8); p = random.randrange(-12, 13)
    if p == 0 or (p * m) % r: continue
    nu = p * m // r
    X, U, al, be = (random.randrange(-500, 500) for _ in range(4))
    t = (2 * p * X) % m
    for e0 in {t, t - m}:
        if e0 == 0 or 2 * abs(e0) > m: continue
        k1 = random.randrange(0, 50); N = random.randrange(0, 4 * m)
        s = 0
        for i in range(N):
            Y = qY(m, X, U, al, be, k1 + i)
            s += ee(F(nu * Y, m ** 3) % 1)
        lhs = abs(s) * abs(e0); rhs = r * m
        ok(lhs <= rhs + 1e-6, f"drift_bound m={m} r={r} p={p} e0={e0} N={N}")
        worst = max(worst, lhs / rhs); n_dr += 1
print("drift_bound:", n_dr, "cases, worst ratio", round(worst, 4))

# ---------- Long / Short algebra ----------
n_alg = 0
for _ in range(40000):
    U = random.randrange(-60, 61); V = random.randrange(-60, 61)
    if U != 0:
        ok(V * V * (27 * U - 8 * V) != 0 or U * U * (27 * V - 8 * U) != 0, "mixed_ne"); n_alg += 1
for x in range(-60, 61):
    for m in range(0, 200):
        ok(math.gcd(abs(x) ** 3, m) <= math.gcd(x * x, m) ** 2, f"gcd_cube_le {x} {m}")
for _ in range(40000):
    m = random.randrange(1, 300); a = random.randrange(-300, 300); c = random.randrange(-300, 300)
    q = random.randrange(-50, 50)
    U = q * a ** 3 + m * random.randrange(-5, 5); V = q * c ** 3 + m * random.randrange(-5, 5)
    g = math.gcd(abs(c * c * (3 * a - 2 * c)), m)
    ok((V * V * (27 * U - 8 * V)) % g == 0, "mixed_gcd"); n_alg += 1
    # allFour
    r = random.randrange(-30, 30); Kk = r * (3 * a * c * c - 2 * c ** 3) + m * random.randrange(-5, 5)
    B = 3 * q * r; Cc = q * Kk + 2 * r * V; D = B * B * V; Z = 3 * r * B * V
    ok((D * a ** 3 - Z * U) % m == 0 and (D * a * a * c - q * Cc * Cc) % m == 0 and
       (D * a * c * c - B * V * Cc) % m == 0 and (D * c ** 3 - Z * V) % m == 0, "allFour")

# X3_form via je3/jz3: abs coefficient sum in the monomial basis <= 64 for every subset
import itertools as it
def jz3_mono():
    # coefficients of a^3, a^2 c, a c^2, c^3 for each of the ten terms
    # a^3; 3a^2(c-a); 3a(c-a)^2; (c-a)^3; -3a^2c; -6a(c-a)c; -3(c-a)^2c; 3ac^2; 3(c-a)c^2; -c^3
    return [(1,0,0,0),(-3,3,0,0),(3,-6,3,0),(-1,3,-3,1),(0,-3,0,0),(0,6,-6,0),(0,-3,6,-3),(0,0,3,0),
            (0,0,-3,3),(0,0,0,-1)]
mono = jz3_mono()
# cross-check the monomial table against jz3 numerically
for a in range(-4, 5):
    for c in range(-4, 5):
        jz3 = [a**3, 3*a*a*(c-a), 3*a*(c-a)**2, (c-a)**3, -(3*a*a*c), -(6*a*(c-a)*c),
               -(3*(c-a)**2*c), 3*a*c*c, 3*(c-a)*c*c, -c**3]
        for t in range(10):
            x0, x1, x2, x3 = mono[t]
            ok(jz3[t] == x0*a**3 + x1*a*a*c + x2*a*c*c + x3*c**3, "mono table")
mx = 0
for S in range(1 << 10):
    v = [0, 0, 0, 0]
    for t in range(10):
        if S >> t & 1:
            for i in range(4): v[i] += mono[t][i]
    mx = max(mx, sum(abs(x) for x in v))
ok(mx <= 64, "X3_form 64")
print("algebra:", n_alg, "random; X3_form max abs coefficient sum over all 1024 subsets =", mx)

print("TOTAL FAILURES:", len(fails))
