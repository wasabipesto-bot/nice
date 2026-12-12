#!/usr/bin/env python3
"""blueprintE_check.py: numerical and exact checks behind PUSH24/E/BLUEPRINT-E.md.

Standard library only.  Run:  nice -n 19 timeout 300 python3 -I blueprintE_check.py > blueprintE_check_out.txt
Sections are cited in the blueprint as [bc §n].  Exit status 0 iff every check passes.
"""
import math
import random
import sys
import time
from fractions import Fraction as F
from itertools import combinations, product

T0 = time.time()
FAILS = []
COUNT = {}


def check(sec, name, ok, info=""):
    COUNT[sec] = COUNT.get(sec, 0) + 1
    if not ok:
        FAILS.append((sec, name, info))
        print(f"  FAIL [{sec}] {name} {info}")


def head(sec, title):
    print(f"\n== §{sec}. {title}")


def done(sec, msg=""):
    bad = sum(1 for f in FAILS if f[0] == sec)
    print(f"  §{sec}: {COUNT.get(sec, 0)} checks, {bad} failed. {msg}")


def log2floor(b):
    return b.bit_length() - 1


def kapE(j, rho):
    return 26 * (3 * j + rho) + 1


def lamE(b, j, rho, sig):
    return (161 * j + 53 * rho + sig + 3) * (log2floor(b) + 1)


def prime_factors(n):
    ps, d = [], 2
    while d * d <= n:
        if n % d == 0:
            ps.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        ps.append(n)
    return ps


random.seed(20261212)

# ---------------------------------------------------------------------------------------------------------
head(1, "the exceptional set: exponent bookkeeping of card_excE_le (blueprint E-D1, §5.3)")
# identity  5j + rho + 2 kappa + 1 + sigma = 161 j + 53 rho + sigma + 3   for all j, rho, sigma
for j in range(0, 60):
    for rho in range(0, 12):
        for sig in range(0, 8):
            N = 5 * j + rho + 2 * kapE(j, rho)
            check(1, "W identity", N + 1 + sig == 161 * j + 53 * rho + sig + 3, (j, rho, sig))
# (j+1) 2^j <= 4^j  and hence  #famE <= (j+1)(2b)^j <= b^(2j)  for b >= 4
for j in range(0, 400):
    check(1, "(j+1)2^j<=4^j", (j + 1) * 2 ** j <= 4 ** j, j)
for b in (4, 5, 7, 10, 64, 2 ** 100):
    for j in range(0, 12):
        fam = sum(math.comb(2 * b, i) for i in range(0, j + 1))
        check(1, "#famE <= (j+1)(2b)^j", fam <= (j + 1) * (2 * b) ** j, (b, j))
        check(1, "#famE <= b^(2j)", fam <= b ** (2 * j), (b, j))
# the count in exact integers:  (6 b^N + b) * b^sigma <= b^(N+1+sigma) <= 2^lam   (b >= 7; b < 2^(l+1))
for l in (100, 101, 137, 256):
    for b in (2 ** l, 2 ** l + 1, 3 * 2 ** (l - 1) + 5, 2 ** (l + 1) - 1):
        assert log2floor(b) == l
        for (j, rho, sig) in ((0, 0, 0), (1, 1, 0), (1, 1, 1), (2, 3, 4), (6, 1, 2), (10, 1, 2), (3, 2, 1)):
            N = 5 * j + rho + 2 * kapE(j, rho)
            lam = lamE(b, j, rho, sig)
            check(1, "6b^N+b<=b^(N+1)", 6 * b ** N + b <= b ** (N + 1), (l, j))
            check(1, "b^(N+1+sig)<=2^lam", b ** (N + 1 + sig) <= 2 ** lam, (l, j, rho, sig))
            # hence #E * b^sig <= (6 b^N + b) (b/2)^lam b^sig <= b^lam  (as reals), i.e.
            # (6 b^N + b) b^sig <= 2^lam
            check(1, "#E b^sig <= b^lam", (6 * b ** N + b) * b ** sig <= 2 ** lam, (l, j, rho, sig))
# the law-of-large-numbers set (j = K = 2(l+1)+6, rho = 2, sigma = 1), exponents only
for l in (100, 150, 300, 1000, 5000):
    b = 2 ** (l + 1) - 1
    j = 2 * (l + 1) + 6
    N = 5 * j + 2 + 2 * kapE(j, 2)
    lam = lamE(b, j, 2, 1)
    check(1, "LLN set exponents", (N + 2) * (l + 1) <= lam, l)
done(1, "#E·b^σ ≤ b^λ with λ = (161j+53ρ+σ+3)(ℓ+1), for every j, ρ, σ ≥ 0.")

# ---------------------------------------------------------------------------------------------------------
head(2, "E-D1: the cancellation lemma and the count of prime-power-divisible low parts (toy sizes, exhaustive)")
# (a) gcd(n0, b^N) | b^(lam-1) when no p^lam | n0 (p | b prime);  (b) b^N | Z n0, N >= 2 lam - 1  =>  b^lam | Z
tot = 0
for b in (2, 3, 4, 6, 8, 9, 10, 12, 18, 30):
    ps = prime_factors(b)
    for lam in (1, 2, 3):
        for N in range(2 * lam - 1, 2 * lam + 2):
            M = b ** N
            for n0 in range(0, min(4 * b ** min(lam + 1, 3), 3000)):
                free = all(n0 % (p ** lam) != 0 for p in ps)
                if not free:
                    continue
                g = math.gcd(n0, M)
                check(2, "gcd | b^(lam-1)", (b ** (lam - 1)) % g == 0, (b, lam, N, n0))
                # all Z in a window with b^N | Z*n0 are the multiples of M/g: check the smallest
                Z0 = M // g
                check(2, "b^lam | Z", Z0 % (b ** lam) == 0, (b, lam, N, n0))
                tot += 1
# necessity of N >= 2 lam - 1 (the buffer): N = 2 lam - 2 fails somewhere
bad = 0
for b in (4, 6, 12):
    ps = prime_factors(b)
    lam = 2
    N = 2 * lam - 2
    for n0 in range(1, b ** 3):
        if all(n0 % (p ** lam) != 0 for p in ps):
            g = math.gcd(n0, b ** N)
            if (b ** N // g) % (b ** lam) != 0:
                bad += 1
check(2, "buffer needed", bad > 0, bad)
# (c) #{a < b^lam : exists p | b prime, p^lam | a} <= omega(b) (b/2)^lam <= b (b//2)^lam
for b in (2, 3, 4, 6, 10, 12, 30):
    ps = prime_factors(b)
    for lam in (1, 2, 3, 4):
        if b ** lam > 200000:
            continue
        cnt = sum(1 for a in range(b ** lam) if any(a % (p ** lam) == 0 for p in ps))
        check(2, "count div", cnt <= len(ps) * (b // 2) ** lam and cnt <= b * (b // 2) ** lam,
              (b, lam, cnt))
        # exact count for one prime
        for p in ps:
            c1 = sum(1 for a in range(b ** lam) if a % (p ** lam) == 0)
            check(2, "count one prime", c1 == (b // p) ** lam, (b, p, lam))
done(2, f"{tot} low parts; the buffer 2λ−1 is sharp ({bad} failures at N = 2λ−2).")

# ---------------------------------------------------------------------------------------------------------
head(3, "Lemma P as designed: cleared denominators give the resonance, with the factor n0 cancelled (toy)")


def lemmaP_case(b, s, lam, pos, h, n0, Q):
    """pos: list of (e, t); h: list of ints.  Returns (case, premise, conclusion)."""
    mu = max(t + 1 for (e, t), hh in zip(pos, h) if hh != 0)
    A = sum(hh * b ** (mu - (t + 1)) for (e, t), hh in zip(pos, h) if e == 2 and hh != 0)
    B = sum(hh * b ** (mu - (t + 1)) for (e, t), hh in zip(pos, h) if e == 3 and hh != 0)
    E2 = F(A, b ** mu)
    E3 = F(B, b ** mu)
    g3 = b ** (3 * s) * E3
    g2 = b ** (2 * s) * (E2 + 3 * n0 * E3)
    g1 = b ** s * (2 * n0 * E2 + 3 * n0 * n0 * E3)
    M = b ** lam
    if mu >= 2 * s + lam:
        prem = (Q * g3).denominator == 1 and (Q * g2).denominator == 1
        concl = (Q * (A + 3 * n0 * B)) % M == 0
        return 1, prem, concl
    prem = (Q * g3).denominator == 1 and (Q * g2).denominator == 1 and (Q * g1).denominator == 1
    concl = (Q * (2 * A + 3 * n0 * B)) % M == 0
    return 2, prem, concl


hits = [0, 0, 0]
for b in (6, 10, 12):
    ps = prime_factors(b)
    # s >= lam + 2 is needed for case 2 (mu < 2s + lam) to occur at positions t >= s + 2 lam
    for (s, lam) in ((1, 1), (3, 1), (4, 1), (2, 2), (4, 2), (5, 2), (6, 3)):
        lo = s + 2 * lam
        for trial in range(6000):
            k = random.choice((1, 1, 2, 3))
            pos = random.sample([(e, t) for e in (2, 3) for t in range(lo, lo + 4)], k)
            h = []
            for (e, t) in pos:
                n = b ** (t + 1)
                c = random.choice((1, -1, 2, 3, 5, 7))
                for p in ps:
                    c *= p ** random.randint(0, t + 1)
                c = ((c + n // 2) % n) - n // 2          # centred residue modulo b^(t+1)
                h.append(c)
            if all(x == 0 for x in h):
                continue
            n0 = random.choice((1, 5, 7, 11, 13, 17))
            for p in ps:
                n0 *= p ** random.choice((0, 0, 1, lam - 1, lam, 2 * lam + 1))
            free = all(n0 % (p ** lam) != 0 for p in ps)
            Q = random.choice((1, 1, 5, 7))
            for p in ps:
                Q *= p ** random.randint(0, 2 * lam + 3)
            case, prem, concl = lemmaP_case(b, s, lam, pos, h, n0, Q)
            if prem and (case == 1 or free):
                hits[case] += 1
                check(3, "premise => ResK", concl, (b, s, lam, pos, h, n0, Q))
            if prem and case == 2 and not free and not concl:
                hits[0] += 1  # the hypothesis on n0 is used: failures exist without it
check(3, "both cases exercised", hits[1] > 100 and hits[2] > 100 and hits[0] > 0, hits)
done(3, f"case 1: {hits[1]} hits, case 2: {hits[2]} hits (all resonant); "
        f"{hits[0]} case-2 premises with n0 divisible by some p^λ where the conclusion fails.")

# ---------------------------------------------------------------------------------------------------------
head(4, "E-D2: Bonferroni for products (prod_one_sub_bonf), exact rationals")


def esym(a, k):
    return sum(math.prod(c) for c in combinations(a, k)) if k <= len(a) else F(0)


for trial in range(400):
    n = random.randint(0, 7)
    a = [F(random.randint(0, 12), 12) for _ in range(n)]
    if random.random() < 0.3:
        a = [F(random.randint(0, 1)) for _ in range(n)]
    prod_ = math.prod([1 - x for x in a]) if a else F(1)
    es = [esym(a, k) for k in range(0, n + 3)]
    for K in range(0, n + 3):
        TK = sum((-1) ** k * es[k] for k in range(K))
        check(4, "sign", (-1) ** K * (prod_ - TK) >= 0, (a, K))
        check(4, "abs", abs(prod_ - TK) <= es[K], (a, K))
# the uniform model: avoid-probability and its truncation
for (b, g, q) in ((5, 4, 1), (5, 4, 2), (7, 6, 2), (10, 9, 3), (12, 12, 2)):
    r = F(q, b)
    for K in range(0, g + 2):
        TK = sum((-1) ** k * math.comb(g, k) * r ** k for k in range(K))
        check(4, "model", abs((1 - r) ** g - TK) <= math.comb(g, K) * r ** K, (b, g, q, K))
# count_avoid's bound against an exactly uniform toy fibre (all b^g digit strings): epsilon = 0
for (b, g) in ((3, 4), (4, 4), (5, 3)):
    strings = list(product(range(b), repeat=g))
    X = len(strings)
    for q in (1, 2):
        U = set(range(q))
        A = sum(1 for w in strings if all(d not in U for d in w))
        check(4, "uniform avoid", A == (b - q) ** g, (b, g, q))
    # second-moment identity  sum_x N0(x)^2 = sum_{v,w} A_{v,w}
    lhs = sum((b - len(set(w))) ** 2 for w in strings)
    rhs = sum(sum(1 for w in strings if v not in w and u not in w) for v in range(b) for u in range(b))
    check(4, "second moment identity", lhs == rhs, (b, g))
done(4)

# ---------------------------------------------------------------------------------------------------------
head(5, "the law of large numbers on a fibre: tail, error and variance budget (K = 2(l+1)+6, rho = 2)")
for l in (100, 101, 128, 200, 500, 2000):
    for b in (2 ** l, 2 ** (l + 1) - 1):
        K = 2 * (l + 1) + 6
        fK = math.factorial(K)
        check(5, "3!*4^(K-3)<=K!", 6 * 4 ** (K - 3) <= fK, l)
        check(5, "2^(K-3)>=8b^2", 2 ** (K - 3) >= 8 * b * b, l)
        # 3 * C(g,K) (q/b)^K <= 3 q^K / K! <= 3 * 2^K / K!  <= 1/(2 b^2)   (q <= 2, g <= b)
        check(5, "tail", F(3 * 2 ** K, fK) <= F(1, 2 * b * b), l)
        # the Lean route: 2^K/K! <= (4/3) 2^-(K-3)
        check(5, "tail route", F(2 ** K, fK) <= F(4, 3) / 2 ** (K - 3), l)
# C(g,K)(q/b)^K <= q^K/K! for g <= b  (small exact cases)
for (b, g, q, K) in ((10, 10, 2, 3), (50, 49, 2, 7), (50, 50, 1, 4), (97, 80, 2, 10)):
    check(5, "choose bound", F(math.comb(g, K) * q ** K, b ** K) <= F(q ** K, math.factorial(K)), (b, g, q, K))
# (1 + q/b)^g <= e^q <= 9 (q <= 2);  e^2 < 7.39
check(5, "e^2<9", math.e ** 2 < 7.39 and 2.7182818286 ** 2 < 9)
for b in (2, 3, 10, 1000, 10 ** 9):
    check(5, "(1+2/b)^b<=9", (1 + 2 / b) ** b <= 7.39, b)
# eta_q <= 2/b^2 * 9 + 1/(2b^2) <= 19/b^2 ; variance: b + b*eta1 + b^2*eta2 + 2 b^2 eta1 <= b + 58 <= 1.5 b
for b in (2 ** 100, 2 ** 300):
    eta = F(18, b * b) + F(1, 2 * b * b)
    check(5, "eta<=19/b^2", eta <= F(19, b * b))
    var = b + b * F(19, b * b) + b * b * F(19, b * b) + 2 * b * b * F(19, b * b)
    check(5, "variance <= 1.5 b", var <= F(3, 2) * b, b)
# the algebra of the variance bound: for random pi1, eta's, with pi2 <= pi1^2:
for trial in range(2000):
    b = random.randint(2, 60)
    p1 = F(random.randint(0, 100), 100)
    p2 = p1 * p1 * F(random.randint(0, 100), 100)
    e1 = F(random.randint(0, 100), 10000)
    e2 = F(random.randint(0, 100), 10000)
    mu = b * p1
    # worst case of the three sums allowed by the hypotheses
    S1lo = b * (p1 - e1)
    S2hi = b * (p1 + e1) + b * (b - 1) * (p2 + e2)
    lhs = S2hi - 2 * mu * S1lo + mu * mu
    rhs = b + b * e1 + b * b * e2 + 2 * b * b * e1
    check(5, "variance algebra", lhs <= rhs, (b, p1, p2, e1, e2))
# pi2 <= pi1^2:  (1-2/b)^g <= (1-1/b)^(2g)
for b in range(2, 40):
    for g in range(0, b + 1):
        check(5, "pi2<=pi1^2", F(b - 2, b) ** g <= F(b - 1, b) ** (2 * g), (b, g))
done(5)

# ---------------------------------------------------------------------------------------------------------
head(6, "parameters of the law of large numbers over I_b (paramsL)")


def LL(b):
    return (b + 3) // 5


def paramsL(b):
    l = log2floor(b)
    K = 2 * (l + 1) + 6
    lam = lamE(b, K, 2, 1)
    kap = kapE(K, 2)
    L = LL(b)
    m = L - 2
    s = lam
    T = m - s
    lo = s + 2 * lam
    hi2 = 2 * m - kap - 2
    hi3 = 3 * m - kap - 2
    g = max(0, hi2 + 1 - lo) + max(0, hi3 + 1 - lo)
    return l, K, lam, kap, L, m, s, T, lo, hi2, hi3, g


for l in (100, 101, 120, 200, 333):
    for base in (2 ** l, 2 ** l + 12345, 2 ** (l + 1) - 40):
        for d in range(0, 5):
            b = base + d
            if b % 5 == 1:
                continue
            l_, K, lam, kap, L, m, s, T, lo, hi2, hi3, g = paramsL(b)
            check(6, "lam formula", lam == 322 * (l_ + 1) ** 2 + 1076 * (l_ + 1), b)
            check(6, "kap formula", kap == 156 * (l_ + 1) + 521, b)
            check(6, "3lam+kap+2<=L", 3 * lam + kap + 2 <= L, b)
            check(6, "T>=s+lam+kap", s + lam + kap <= T, b)
            check(6, "g<=b", g <= b, b)
            check(6, "b-g<=6lam+2kap+12", b <= g + 6 * lam + 2 * kap + 12, b)
            check(6, "edge", 12 * lam + 4 * kap + 25 <= 4000 * (l_ + 1) ** 2, b)
            check(6, "pos<len", hi2 < 2 * L - 1 and hi3 < 3 * L - 2, b)
            check(6, "hi honest", hi2 + kap + 2 == 2 * m and hi3 + kap + 2 == 3 * m, b)
            check(6, "t+1<=b", hi3 + 1 <= b, b)
            check(6, "b<=5L<=b+3", b <= 5 * L <= b + 3, b)
# the polynomial inequality behind `edge` for every l >= 100
for l in range(100, 30000):
    q = (l + 1) ** 2
    check(6, "edge poly", 12 * (322 * q + 1076 * (l + 1)) + 4 * (156 * (l + 1) + 521) + 25 <= 4000 * q, l)
    check(6, "101(l+1)<=q", 101 * (l + 1) <= q, l)
# 10^9 (l+1)^2 <= 2^l for l >= 100 (base case and step)
check(6, "big_ell2 base", 10 ** 9 * 101 ** 2 <= 2 ** 100)
for l in range(100, 2000):
    check(6, "big_ell2 step", (l + 2) ** 2 <= 2 * (l + 1) ** 2, l)
# what b the parameter set really needs (information)
l = 20
while True:
    b = 2 ** l
    l_, K, lam, kap, L, m, s, T, lo, hi2, hi3, g = paramsL(b)
    if 3 * lam + kap + 2 <= L:
        break
    l += 1
print(f"  information: the LLN parameter set is consistent from b = 2^{l} on (the design assumes 2^100).")
l_, K, lam, kap, L, m, s, T, lo, hi2, hi3, g = paramsL(2 ** 100)
print(f"  at b = 2^100: K = j = {K}, λ = {lam}, κ = {kap}, edge 12λ+4κ+25 = {12 * lam + 4 * kap + 25}"
      f" = {(12 * lam + 4 * kap + 25) / 101 ** 2:.1f}·(ℓ+1)², sqrt(b) = {2 ** 50}")
done(6)

# ---------------------------------------------------------------------------------------------------------
head(7, "the model mean against b/e (mu_near):  -1 <= b(1-1/b)^g - b/e <= b - g")
worst_lo, worst_hi = 0.0, -1e9
for b in range(2, 400):
    for g in range(0, b + 1):
        d = b * (1 - 1 / b) ** g - b / math.e
        check(7, "lower", d >= -1 + 1e-12, (b, g))
        check(7, "upper", d <= (b - g) + 1e-9, (b, g))
        worst_lo = min(worst_lo, d)
        worst_hi = max(worst_hi, d - (b - g))
# the two steps of the proof
for b in range(2, 400):
    check(7, "(1-1/b)^(b-1)>=1/e", (1 - 1 / b) ** (b - 1) >= 1 / math.e, b)
for trial in range(3000):
    x = random.uniform(0, 1)
    check(7, "exp(-x)-exp(-1)<=1-x", math.exp(-x) - math.exp(-1) <= 1 - x + 1e-15, x)
done(7, f"min of the difference {worst_lo:.4f} (≥ −1); max of difference − (b−g) = {worst_hi:.4f} (≤ 0).")

# ---------------------------------------------------------------------------------------------------------
head(8, "from fibres to I_b: the constant 3/t² for every t > 0")
# case t^2 <= b/2:  (3/2)/t^2 + 3/b <= 3/t^2 ;  case t^2 > b/2:  t sqrt(b) > b/sqrt(2) > 0.64 b >= |D - (1-1/e) b|
for b in (2 ** 100, 10 ** 40):
    for t2 in (F(1, 100), F(1), F(b, 1000), F(b, 2)):
        check(8, "case small t", F(3, 2) / t2 + F(3, b) <= 3 / t2, (b, t2))
check(8, "case large t", 1 / math.sqrt(2) > 0.64 and 1 - 1 / math.e < 0.64 and 1 / math.e < 0.64)
# uncovered roots: 2 b^m + #I/b <= 3 #I / b  when #I >= b^(L-1), m = L-2
for (b, L) in ((10, 5), (2 ** 100, 7)):
    I = b ** (L - 1)
    check(8, "uncovered", 2 * b ** (L - 2) + F(I, b) <= F(3 * I, b), (b, L))
# almost_all_lower: t = eps sqrt(b)/2, edge <= eps b / 2  =>  3/t^2 = 12/(eps^2 b)
eps, b = F(1, 1000), 2 ** 100
t2 = eps * eps * b / 4
check(8, "lower corollary", 3 / t2 == 12 / (eps * eps * b))
done(8)

# ---------------------------------------------------------------------------------------------------------
head(9, "θ = 0.6405: parameters (j = K = 10, ρ = 1, σ = 2) and numerics (numericsT)")
x = F(79999, 100000)
part = sum(x ** i / math.factorial(i) for i in range(9))
check(9, "partial sum of exp(0.79999)", part >= F(1000000, 449335), float(part))
print(f"  Σ_(i<9) x^i/i! = {float(part):.9f} ≥ 10^6/449335 = {10 ** 6 / 449335:.9f}; exp(0.79999) = {math.exp(0.79999):.9f}")
ymin, c = F(19999, 100000), F(449336, 1000000)
val = ymin + (1 - ymin) * (1 - c)
check(9, "final inequality at the extreme", val >= F(6405, 10000), float(val))
print(f"  y + (1−y)(1 − π − η) ≥ {float(val):.7f} ≥ 0.6405 (margin {float(val) - 0.6405:.2e}); "
      f"the method's supremum 0.2 + 0.8(1 − e^−0.8) = {0.2 + 0.8 * (1 - math.exp(-0.8)):.7f}")
check(9, "method sup", 0.2 + 0.8 * (1 - math.exp(-0.8)) > 0.6405)


def paramsT(b):
    l = log2floor(b)
    lam = lamE(b, 10, 1, 2)
    kap = kapE(10, 1)
    L = LL(b)
    s = (L - 1 - lam - kap) // 2
    T = L - 1 - s
    lo = s + 2 * lam
    hi2 = 2 * (L - 1) - kap - 2
    hi3 = 3 * (L - 1) - kap - 2
    g = (hi2 + 1 - lo) + (hi3 + 1 - lo)
    return l, lam, kap, L, s, T, lo, hi2, hi3, g


for l in (100, 101, 150, 400):
    for base in (2 ** l, 2 ** l + 777, 2 ** (l + 1) - 30):
        for d in range(5):
            b = base + d
            if b % 5 == 1:
                continue
            l_, lam, kap, L, s, T, lo, hi2, hi3, g = paramsT(b)
            check(9, "kap=807", kap == 807 and lam == 1668 * (l_ + 1), b)
            check(9, "lam<=s", 1 <= lam <= s, b)
            check(9, "T>=s+lam+kap", s + lam + kap <= T, b)
            check(9, "s+T=L-1", s + T == L - 1, b)
            check(9, "greedy 10(s-lam)<=b", 10 * (s - lam) <= b, b)
            check(9, "y>=0.19999", 19999 * b <= 100000 * 2 * (s - lam), b)
            check(9, "2(s-lam)<=b", 2 * (s - lam) <= b, b)
            check(9, "G>=0.79999", 79999 * b <= 100000 * g, b)
            check(9, "g<=b", g <= b, b)
            check(9, "pos<len", hi2 < 2 * L - 1 and hi3 < 3 * L - 2 and hi3 + 1 <= b, b)
            # eta_1 = (2/b)(1+1/b)^g + 3 C(g,10)/b^10 <= 6/b + 3/10! <= 10^-6
            eta = F(6, b) + F(3, math.factorial(10))
            check(9, "eta<=1e-6", eta <= F(1, 10 ** 6), b)
            # prefix: #E <= b^(lam-2) < b^(lam-1) = number of prefixes a' = -1 mod b
check(9, "3/10!", F(3, math.factorial(10)) < F(83, 10 ** 8))
check(9, "(1+1/b)^b<=3", all((1 + 1 / b) ** b <= 2.72 for b in (2, 10, 10 ** 6)))
done(9)

# ---------------------------------------------------------------------------------------------------------
head(10, "E1 against PROOF: the two parameter sets side by side (information) and the range of j")
for (j, rho, sig) in ((1, 1, 0), (6, 1, 2), (10, 1, 2), (4, 2, 1)):
    b = 2 ** 100
    l = 100
    W = 160 * j + 53 * rho + sig + 5
    lamP = 4 * (W * (l + 1) + j + 4)
    lamD = lamE(b, j, rho, sig)
    print(f"  j={j} ρ={rho} σ={sig}: PROOF λ = {lamP} (buffer λ); design λ = {lamD} (buffer 2λ = {2 * lamD});"
          f" κ = {kapE(j, rho)}")
    check(10, "design buffer <= PROOF buffer", 2 * lamD <= lamP, (j, rho, sig))
# largest j with 3*(2 lam) ... : admissibility s = lam: need m >= 3 lam + kap with m = L - 2 (design)
for l in (100, 200):
    b = 2 ** l
    L = LL(b)
    lo_, hi_ = 1, b
    while lo_ < hi_:
        mid = (lo_ + hi_ + 1) // 2
        if 3 * lamE(b, mid, 1, 1) + kapE(mid, 1) + 2 <= L:
            lo_ = mid
        else:
            hi_ = mid - 1
    print(f"  b = 2^{l}: largest j with 3λ+κ+2 ≤ L (ρ = σ = 1): {lo_:.3e} = b/({b / lo_ / l:.0f}·log₂ b)")
    check(10, "j range", lo_ > b // (3000 * l), l)
done(10)

# ---------------------------------------------------------------------------------------------------------
print(f"\ntotal checks: {sum(COUNT.values())}, failed: {len(FAILS)}; time {time.time() - T0:.1f} s")
if FAILS:
    for f in FAILS[:20]:
        print("FAILED:", f)
    sys.exit(1)
print("ALL CHECKS PASSED")
