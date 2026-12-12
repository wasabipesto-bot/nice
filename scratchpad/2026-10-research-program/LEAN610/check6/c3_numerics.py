"""Independent exact check of the BLUEPRINT-6 parameters and final inequality at extreme bases.
Run: nice -n 19 timeout 300 python3 -I c3_numerics.py"""
import random
from fractions import Fraction as Fr
from math import comb

random.seed(612)
KAP = 365


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, r = n - 1, 0
    while d % 2 == 0:
        d //= 2
        r += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41):
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(r - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def params(b):
    ell = b.bit_length() - 1                     # Nat.log 2 b
    lam = 800 * (ell + 1)
    L = (b + 3) // 5
    s = max(L - 1 - lam - KAP, 0) // 2
    T = L - 1 - s
    g = (2 * L - KAP - 4 - (s + lam) + 1) + (3 * L - KAP - 5 - (s + lam) + 1)
    return ell, lam, L, s, T, g


def structural(b):
    """every side condition the §4 lemmas need, exactly; returns list of failures"""
    ell, lam, L, s, T, g = params(b)
    f = []
    if b % 5 == 1: f.append("b%5=1")
    if not 2 ** 80 <= b: f.append("2^80<=b (es_res)")
    if not 2 ** 80 * b ** 364 <= b ** KAP: f.append("C<=b^kappa")
    if not 2 ** 68 * b ** 308 <= b ** KAP: f.append("Q<=b^kappa")
    if not 2 ** lam >= 6 * b ** (2 * KAP + 28): f.append("2^lam>=6b^758 (exists_prefix)")
    if not 1 <= lam <= s: f.append("1<=lam<=s")
    if not s + lam + KAP <= T: f.append("s+lam+kap<=T")
    if not 10 * (s - lam) <= b: f.append("10(s-lam)<=b (greedy)")
    if not 3 * L - KAP - 5 + 1 <= b: f.append("t+1<=b on good positions")
    if not sum(comb(g, j) for j in range(1, 5)) <= b ** 5: f.append("#J<=b^5")
    if not L - 1 >= lam: f.append("L-1>=lam (Res_congr on n0)")
    if not 5 * L >= b: f.append("5L>=b")
    return f


def lower_bound(b):
    """exact value of the bound Main proves: (1/b)[2(s-lam) + #V * bracket] with eps = 2 b^-6"""
    ell, lam, L, s, T, g = params(b)
    y = 2 * (s - lam)
    eps = Fr(2, b ** 6)
    br = (Fr(g, b) - Fr(comb(g, 2), b ** 2) + Fr(comb(g, 3), b ** 3) - Fr(comb(g, 4), b ** 4)
          - eps * sum(comb(g, j) for j in range(1, 5)))
    return (y + (b - y) * br) / b


def lean_params_ok(b):
    ell, lam, L, s, T, g = params(b)
    return (1996 * b <= 10000 * 2 * (s - lam) and 7999 * b + 30000 <= 10000 * g and 10 * g <= 8 * b
            and 8 * 10 ** 8 * (ell + 1) <= b)


bases = []
bases += [2 ** 100 + i for i in range(0, 80) if (2 ** 100 + i) % 5 != 1]
p = 2 ** 100 + 1
primes = []
while len(primes) < 6:
    if is_prime(p) and p % 5 != 1:
        primes.append(p)
    p += 2
bases += primes
bases += [2 ** 100 * k for k in (3, 5, 6, 15, 30)]
bases += [3 ** 64, 5 ** 44, 6 ** 39, 10 ** 31]
bases += [2 ** k + i for k in (101, 128, 200, 420, 1000) for i in range(5) if (2 ** k + i) % 5 != 1]
bases += [random.randrange(2 ** 100, 2 ** 300) for _ in range(40)]
bases = [b for b in bases if b % 5 != 1 and b >= 2 ** 100]
lo = None
nfail = 0
for b in bases:
    f = structural(b)
    lb = lower_bound(b)
    if f or lb < Fr(637, 1000) or not lean_params_ok(b):
        nfail += 1
        print("FAIL", b, f, float(lb))
    lo = lb if lo is None or lb < lo else lo
print(f"{len(bases)} bases >= 2^100 (2^100+i, {len(primes)} primes, multiples of 3,5,6,15,30, powers of 3,5,6,10, "
      f"2^k+i up to 2^1000, random): failures {nfail}; least exact bound {float(lo):.9f} (target 0.633)")
b0 = min(bases)
print("at b =", b0, "(2^100+%d)" % (b0 - 2 ** 100), "params", params(b0)[1:4], "bound", float(lower_bound(b0)),
      "losses (b*(0.638613-bound)) =", float((Fr(638613, 10 ** 6) - lower_bound(b0)) * b0))

# how far below 2^100 does the construction still work (all §4 side conditions and the exact bound >= 0.633)?
first_ok = None
for k in range(20, 101):
    oks = []
    for i in range(0, 5):
        b = 2 ** k + i
        if b % 5 == 1:
            continue
        oks.append(not structural(b) and lower_bound(b) >= Fr(633, 1000))
    if all(oks) and first_ok is None:
        first_ok = k
    if not all(oks):
        first_ok = None
print("least k such that 2^k+i (i<5, b%5!=1) and every larger tested 2^k' satisfy every condition and bound >= 0.633:",
      first_ok)
for k in (39, 40, 41, 60, 80):
    b = 2 ** k + 2
    print("  b = 2^%d+2:" % k, structural(b) or "all side conditions hold", "bound %.6f" % float(lower_bound(b)),
          "lean params_ok:", lean_params_ok(b))

# `numerics` corner by exact arithmetic (min over the box is at y=0.1996, G=0.8, beta=1e-4)
y, G, be = Fr(1996, 10000), Fr(8, 10), Fr(1, 10000)
val = y + (1 - y) * (G - G ** 2 / 2 + (G - be) ** 3 / 6 - G ** 4 / 24 - be)
print("numerics corner exact:", float(val), ">= 0.637:", val >= Fr(637, 1000))
# monotonicity used to locate the corner: d/dG bracket > 0 on [0.7999,0.8] at fixed beta, d/dbeta of
# bracket(G=0.7999+beta) < 0, coefficient of y = 1 - bracket > 0
br = G - G ** 2 / 2 + (G - be) ** 3 / 6 - G ** 4 / 24 - be
print("1 - bracket > 0:", 1 - br > 0)
