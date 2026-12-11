#!/usr/bin/env python3
"""check.py -- machine checks for C10U/PROOF.md (one self-contained proof of Theorems A, B, C).

Run:  timeout 300 nice -n 19 python3 -I -u check.py > check_out.txt
Stands alone (standard library only). Sections are cited in PROOF.md as [§x]:
  [§A]   Theorem A: the recursion, every exponent inequality of the induction step, closed forms, the table, the
         properties of Lemma 1.5 -- exact integers / Fractions, d <= 6
  [§A2]  Lemma 1.1 (Dirichlet, exact), Lemma 1.2 (Vinogradov-type, random instances), Lemma 1.3 (van der Corput),
         Lemma 1.4 (differencing, exact)
  [§2]   Lemma 2.1 (product formula) by direct transform; Lemma 2.2 (cells)
  [§3]   Lemma 3.1 (envelope; G_* exact, pointwise bound), Lemma 3.2 (sup |phi1| on ||t|| >= 1/(3b)),
         Lemmas 3.3 (Lipschitz), 3.4 (Dirichlet kernel), 3.5 (telescoping)
  [§4]   Lemma 4.1 (arc mass) by brute force over all h, both parts, and the "<= 4 strings per prefix" count
  [§6]   Lemma 6.1 (b-smooth dichotomy) by brute force, prime-power and composite bases; Lemma 6.2 ((tau))
  [§7]   Lemmas 7.1-7.3: expansions of chi and every chi_J, exact inversion, general P, composite and prime-power b,
         padded values present
  [§7.4] Lemma 7.4 (b), (c) and the two exponents of Proposition 7.5 at extreme parameter sets, lambda_b included
  [§8]   Lemma 8.1 against exact distributions; eps_U*(N) <= 0.21/N; (8.1) at its extreme configurations
  [§9]   Lemma 9.1 exactly; the constants of 9.3 and 9.4; the exact eps(b,w,s) against 25 lambda + 0.43 w^(-1/3)
  [§10]  Lemma 10.1 exactly; the range conditions of 10.2 on a grid; Lambda(151)
  [§11]  B0(d) in 50-digit Decimal; the tables of Section 11; W_low numbers; D(A) <= 67.6A + 190.1
"""
import cmath
import math
import random
import time
from decimal import Decimal, getcontext
from fractions import Fraction as Fr

T0 = time.time()
FAIL = []
rng = random.Random(20261211)


def ok(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  FAIL:", msg)


def cdiv(x):  # exact ceiling of a Fraction / int
    x = Fr(x)
    return -((-x.numerator) // x.denominator)


def clog2(n):  # ceil(log2 n), n >= 1
    return (n - 1).bit_length()


def e_(x):
    return cmath.exp(2j * math.pi * x)


def nrm(x):
    return abs(x - round(x))


def phi1(t, b):
    return sum(e_(-d * t) for d in range(b)) / b


def phi1_abs(t, b):
    t = t - round(t)  # reduce mod 1 first: sin(pi t) for large |t| loses relative accuracy near integers
    s = math.sin(math.pi * t)
    if abs(s) < 1e-15:
        return 1.0
    return abs(math.sin(math.pi * b * t) / (b * s))


def polyval(co, x):
    v = 0
    for cc in reversed(co):
        v = v * x + cc
    return v


# =====================================================================================================
print("[§A] Theorem A: recursion and every exponent inequality of the induction step (exact)")
W = {1: (0, 0, 0, 1)}
for d in range(2, 7):
    a, e, c, f = W[d - 1]
    ed = 4 * e + 2
    ad = 2 * a + 6 * e + 5 + clog2(d)
    f_main, c_main = 2 * f + 4 * e + 4, 2 * a + 6 * e + 3 * f + c + 11
    f_s1, c_s1 = d * (4 * e + 4) - ed, d * (2 * a + 6 * e + 11) - ad
    f_s2 = cdiv(Fr(d * (2 * f + 2 * e + 2), d - 1)) - ed
    c_s2 = cdiv(Fr(d * (a + 3 * e + c + 3 * f + 6), d - 1)) - ad
    fd, cd = max(f_main, f_s1, f_s2), max(c_main, c_s1, c_s2)
    W[d] = (ad, ed, cd, fd)
    ok(f >= d - 1, "f_{d-1} >= d-1")
    ok(d * 2 ** (2 * a + 6 * e + 5) <= 2 ** ad and 2 * e + (2 * e + 2) == ed, "Q <= 2^a_d delta^-e_d, d=%d" % d)
    # Step 1: q_h <= 2^a (delta^2/8)^-e = 2^(a+3e) delta^-2e; eps = 2^(c+3f) delta^-2f M^-(d-1)
    # Step 3: 64 eps/(eta^2 H), eta = 2^-(a+3e+2) delta^(2e+2), 1/H <= 2/M
    ok(6 + (c + 3 * f) + 2 * (a + 3 * e + 2) + 1 == c_main and 2 * f + 2 * (2 * e + 2) == f_main, "main constants")
    ok(c_main <= cd and f_main <= fd, "main case within the recursion")
    ok((a + 3 * e + 5) == (a + 3 * e + 2) + 3, "8/eta = 2^(a+3e+5) delta^-(2e+2)")
    ok(2 * (a + 3 * e + 2) + 6 == 2 * a + 6 * e + 10, "64/eta^2 = 2^(2a+6e+10) delta^-(4e+4)")
    ok((c + 3 * f) + (a + 3 * e + 2) + 4 == a + 3 * e + c + 3 * f + 6, "eps <= eta/16 <=> M^(d-1) >= X2^(d-1)")
    ok(ad + cd >= d * (2 * a + 6 * e + 11) and ed + fd >= d * (4 * e + 4), "small-M branch M < X1")
    ok(Fr(ad + cd) >= Fr(d * (a + 3 * e + c + 3 * f + 6), d - 1) and
       Fr(ed + fd) >= Fr(d * (2 * f + 2 * e + 2), d - 1), "small-M branch M < X2")
    ok(2 * a + 6 * e + 11 >= 11 and 4 * e + 4 >= 4, "X1 >= 2^11 delta^-4 => delta^2 M >= 4, M >= 2")
    print("  d=%d: f-entries (main, X1, X2) = (%d, %d, %d); c-entries = (%d, %d, %d)" %
          (d, f_main, f_s1, f_s2, c_main, c_s1, c_s2))
print("   d   a_d   e_d    c_d    f_d    g_d  2a+c+4")
for d in range(1, 7):
    a, e, c, f = W[d]
    print("  %2d %5d %5d %6d %6d %6d %6d" % (d, a, e, c, f, 2 * e + f, 2 * a + c + 4))
TABLE = {1: (0, 0, 0, 1), 2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134), 5: (518, 170, 2087, 690),
         6: (2064, 682, 10338, 3422)}
ok(all(W[d] == TABLE[d] for d in TABLE), "table of Section 0.2")
for d in range(1, 7):
    a, e, c, f = W[d]
    ok(3 * e == 2 * (4 ** (d - 1) - 1), "e_d closed form")
    if d >= 2:
        ok(f == (d - 1) * e + 2 * d, "f_d = (d-1)e_d + 2d")
        ok(f >= e + 2 * d and f >= e and f >= d and 2 * e + f >= 10 and e + f >= 8, "Lemma 1.5(c) d=%d" % d)
        ok(2 * e + f == (d + 1) * e + 2 * d and e + f == d * e + 2 * d, "g_d, e_d + f_d forms")
for d in range(2, 6):
    ok(all(W[d + 1][i] > W[d][i] for i in (1, 3)), "e, f increasing")
print("  closed forms e_d = (2/3)(4^(d-1)-1), f_d = (d-1)e_d + 2d; f >= d, f >= e, g >= 10, e+f >= 8: ok (d <= 6)")

# =====================================================================================================
print("\n[§A2] Lemmas 1.1-1.4")
for trial in range(300):
    gam = Fr(rng.randint(0, 10 ** 9), rng.randint(1, 10 ** 9))
    N = rng.randint(1, 300)
    best = min(abs(Q * gam - round(Q * gam)) for Q in range(1, N + 1))
    ok(best <= Fr(1, N + 1), "Lemma 1.1")
print("  Lemma 1.1: 300 random rationals, exact: ok")
# Lemma 1.2 on random instances: beta near a rational a/q with small perturbation
cnt12 = 0
for trial in range(400):
    q0 = rng.randint(1, 12)
    beta = rng.randint(0, q0 - 1) / q0 + rng.uniform(-1, 1) * 10 ** rng.uniform(-7, -3)
    H = rng.choice([2000, 5000, 20000])
    eta = rng.choice([0.25, 0.5, 1.0])
    if H < 64 / eta ** 2:
        continue
    eps = rng.uniform(0.2, 1.0) * eta / 16
    good = sum(1 for h in range(1, H + 1) if nrm(h * beta) <= eps)
    if good < eta * H:
        continue
    cnt12 += 1
    found = any(nrm(q * beta) <= 8 * q * eps / (eta * H) + 1e-12 for q in range(1, int(8 / eta) + 1))
    ok(found, "Lemma 1.2 conclusion")
print("  Lemma 1.2: %d random instances with >= eta H good h: conclusion holds in each" % cnt12)


def shift_diff(co, h):
    d = len(co) - 1
    out = [Fr(0)] * (d + 1)
    for i, ci in enumerate(co):
        for j in range(i + 1):
            out[j] += ci * math.comb(i, j) * Fr(h) ** (i - j)
        out[i] -= ci
    return out


for d in (4, 5):
    for trial in range(30):
        co = [Fr(rng.randint(-10 ** 6, 10 ** 6), rng.randint(1, 10 ** 6)) for _ in range(d + 1)]
        h = rng.randint(1, 50)
        dc = shift_diff(co, h)
        ok(dc[d] == 0 and dc[d - 1] == d * co[d] * h, "Lemma 1.4 top coefficient")
        for x in range(-3, 4):
            ok(polyval(dc, x) == polyval(co, x + h) - polyval(co, x), "Lemma 1.4 values")
print("  Lemma 1.4: 60 random rational P (d = 4, 5), exact: ok")
worst = 0.0
for d in (2, 3, 4, 5):
    for trial in range(20):
        M = rng.choice([1, 2, 3, 17, 64, 200])
        co = [rng.random() for _ in range(d + 1)]
        vals = [polyval(co, m) for m in range(M)]
        S = sum(e_(v) for v in vals)
        rhs = M + 2 * sum(abs(sum(e_(vals[m + hh] - vals[m]) for m in range(M - hh))) for hh in range(1, M))
        ok(abs(S) ** 2 <= rhs + 1e-6, "Lemma 1.3")
        worst = max(worst, abs(S) ** 2 / rhs)
print("  Lemma 1.3: 80 random real polynomials, max |S|^2/(M + 2 sum|S_h|) = %.4f" % worst)

# =====================================================================================================
print("\n[§2] Lemma 2.1 (product formula) and Lemma 2.2 (cells)")
for b, w in [(3, 3), (4, 2), (4, 3), (6, 2), (6, 3), (10, 2)]:
    fs = [[complex(rng.uniform(-1, 1), rng.uniform(-1, 1)) for _ in range(b)] for _ in range(w)]
    BW = b ** w

    def F(N):
        pr = 1
        for i in range(w):
            pr *= fs[i][(N // b ** i) % b]
        return pr

    Fv = [F(N) for N in range(BW)]
    err = 0.0
    Fh = []
    for h in range(BW):
        direct = sum(Fv[N] * e_(-h * N / BW) for N in range(BW)) / BW
        al = h / BW
        prod = 1
        for i in range(w):
            prod *= sum(fs[i][dd] * e_(-dd * b ** i * al) for dd in range(b)) / b
        err = max(err, abs(direct - prod))
        Fh.append(direct)
    inv = max(abs(sum(Fh[h] * e_(h * N / BW) for h in range(BW)) - Fv[N]) for N in range(BW))
    ok(err < 1e-9 and inv < 1e-9, "Lemma 2.1 b=%d w=%d" % (b, w))
    for h in range(BW):
        aj = [(h // b ** (w - j)) % b for j in range(1, w + 1)]
        for i in range(w):
            t = Fr(b ** i * h, BW) % 1
            ok(Fr(aj[i], b) <= t < Fr(aj[i] + 1, b), "Lemma 2.2")
    print("  b=%d w=%d: max |direct - product| = %.1e, inversion error %.1e; cells: ok" % (b, w, err, inv))

# =====================================================================================================
print("\n[§3] Lemmas 3.1-3.5")


def gam(j):
    return 1.0 if j <= 1 else 1 / (2 * (j - 1))


def Hn(n):
    return sum(Fr(1, i) for i in range(1, n + 1))


for b in [64, 65, 67, 81, 100, 125, 128, 1000, 1021]:
    Gs = sum(Fr(1) if min(j, b - j) <= 1 else Fr(1, 2 * (min(j, b - j) - 1)) for j in range(b))
    formula = 3 + Hn(b // 2 - 2) + Fr(1, b - 2) if b % 2 == 0 else 3 + Hn((b - 3) // 2)
    ok(Gs == formula and 1 <= Gs <= math.log(b) + 3.33, "G_* b=%d" % b)
    worst = 0.0
    for _ in range(1500):
        cc = rng.random()
        if rng.random() < 0.3:
            cc = (math.floor(b * cc) + rng.choice([0.0, 1 - 1e-9])) / b
        a_ = rng.randrange(b)
        x = rng.choice([0.0, 1 - 1e-9, rng.random()])
        t = (a_ + x) / b + rng.randint(-2, 2)
        ac = math.floor(b * (cc % 1.0))
        jj = (a_ - ac) % b
        worst = max(worst, phi1_abs(t - cc, b) / gam(min(jj, b - jj)))
    ok(worst <= 1 + 1e-6, "Lemma 3.1(a) b=%d" % b)
    if b in (64, 65, 1021):
        print("  b=%d: G_* = %.5f <= ln b + 3.33 = %.5f; max |phi1(t-c)|/g_c = %.4f" %
              (b, float(Gs), math.log(b) + 3.33, worst))
for b in [64, 67, 100, 1021]:
    sup = 0.0
    n = 20000
    for k in range(n + 1):
        t = 1 / (3 * b) + (0.5 - 1 / (3 * b)) * k / n
        sup = max(sup, phi1_abs(t, b))
    for k in range(2001):  # fine grid near the left end, where the sup sits
        t = 1 / (3 * b) * (1 + k / 2000 * 0.05)
        sup = max(sup, phi1_abs(t, b))
    ok(sup <= 0.8287, "Lemma 3.2 b=%d" % b)
    print("  b=%d: sup |phi1| on ||t|| >= 1/(3b) (grid) = %.5f <= 0.8287" % (b, sup))
ok(abs(math.sin(math.pi / 3) / (math.pi / 3) / 0.998 - 0.82865) < 1e-4 and
   math.sin(math.pi / 3) / (math.pi / 3) / 0.998 <= 0.8287 and 1 - (math.pi / 32) ** 2 / 6 >= 0.998, "3.2 constants")
worstL = 0.0
for b in [2, 7, 64, 100]:
    for _ in range(300):
        x = rng.uniform(-1, 1)
        y = x + rng.uniform(-0.05, 0.05)
        worstL = max(worstL, abs(phi1(x, b) - phi1(y, b)) / (math.pi * (b - 1) * abs(x - y)))
ok(worstL <= 1 + 1e-9, "Lemma 3.3")
for (b, Dd, k) in [(4, 1, 3), (8, 2, 2), (6, 0, 3), (10, 1, 2), (7, 2, 2)]:
    for _ in range(20):
        y = rng.random()
        lhs = 1
        for i in range(Dd, Dd + k):
            lhs *= phi1(b ** i * y, b)
        rhs = sum(e_(-dd * b ** Dd * y) for dd in range(b ** k)) / b ** k
        ok(abs(lhs - rhs) < 1e-9 and abs(rhs) <= min(1, 1 / (2 * b ** k * nrm(b ** Dd * y))) + 1e-12, "Lemma 3.4")
for _ in range(500):
    n = rng.randint(1, 12)
    xs = [cmath.rect(rng.random(), rng.uniform(0, 7)) for _ in range(n)]
    ys = [cmath.rect(rng.random(), rng.uniform(0, 7)) for _ in range(n)]
    px = py = 1
    for x, y in zip(xs, ys):
        px *= x
        py *= y
    ok(abs(px - py) <= sum(abs(x - y) for x, y in zip(xs, ys)) + 1e-12, "Lemma 3.5")
print("  Lemma 3.3 max ratio %.3f; Lemmas 3.4, 3.5: ok" % worstL)

# =====================================================================================================
print("\n[§4] Lemma 4.1 (arc mass) by brute force")


def arcset(b, w, Q, V):
    BW = b ** w
    S = set()
    rats = {Fr(a_, q) for q in range(1, Q + 1) for a_ in range(q)}
    for r in rats:
        centre = r * BW
        lo, hi = math.ceil(centre - V), math.floor(centre + V)
        for h in range(lo, hi + 1):
            S.add(h % BW)
    return S


def ceil_log(x, b):  # ceil(log_b x) for x >= 1 exactly (x a Fraction/int)
    k = 0
    while b ** k < x:
        k += 1
    return k


for (b, w, Q, V) in [(3, 6, 2, 1), (4, 5, 2, 1), (4, 6, 3, 2), (6, 4, 2, 1), (8, 4, 3, 3), (4, 7, 4, 5), (10, 3, 2, 1),
                     (10, 4, 3, 4), (6, 5, 4, 2)]:
    S = arcset(b, w, Q, V)
    p = ceil_log(2 * Q * Q, b)
    s = ceil_log(2 * V + 1, b)
    if p + s <= w:  # the string count
        groups = {}
        for h in S:
            ds = [(h // b ** (w - j)) % b for j in range(1, w + 1)]
            groups.setdefault(tuple(ds[:p]), set()).add(tuple(ds[:w - s]))
        ok(max(len(v) for v in groups.values()) <= 4, "<= 4 strings per prefix")
    for trial in range(5):
        gs = [[rng.random() ** 3 if rng.random() < 0.8 else 1.0 for _ in range(b)] for _ in range(w)]
        for g in gs:
            g[rng.randrange(b)] = 1.0
        G = max(1.0, max(sum(g) for g in gs))
        tot = tot2 = 0.0
        for h in S:
            ds = [(h // b ** (w - j)) % b for j in range(1, w + 1)]
            pr = 1.0
            for j in range(w):
                pr *= gs[j][ds[j]]
            tot += pr
            if p + s <= w:
                pr2 = 1.0
                for j in list(range(p)) + list(range(w - s, w)):
                    pr2 *= gs[j][ds[j]]
                tot2 += pr2
        ok(tot <= 4 * G ** (p + s) + 1e-9 and tot2 <= 4 * G ** (p + s) + 1e-9, "Lemma 4.1 b=%d w=%d" % (b, w))
    print("  b=%d w=%d Q=%d V=%d: #A=%d, p=%d, s=%d: ok" % (b, w, Q, V, len(S), p, s))

# =====================================================================================================
print("\n[§6] Lemma 6.1 (b-smooth dichotomy) by brute force; Lemma 6.2 ((tau))")


def primes_of(n):
    ps, x, p = [], n, 2
    while p * p <= x:
        if x % p == 0:
            ps.append(p)
            while x % p == 0:
                x //= p
        p += 1
    if x > 1:
        ps.append(x)
    return ps


def vp(n, p):
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def smooth(den, ps):
    for p in ps:
        while den % p == 0:
            den //= p
    return den == 1


def dist(x):
    f = x - math.floor(x)
    return min(f, 1 - f)


for b, K, sample in [(3, 1, None), (3, 3, None), (4, 2, None), (5, 2, None), (6, 1, None), (6, 2, None), (7, 2, None),
                     (8, 2, None), (9, 2, None), (10, 1, None), (10, 2, None), (12, 2, None), (15, 2, 3), (30, 1, None),
                     (100, 1, 7)]:
    ps = primes_of(b)
    lam = max(math.log(b) / (vp(b, p) * math.log(p)) for p in ps)
    N0 = 0  # least integer >= lambda_b K, exactly: p^(N0 v_p(b)) >= b^K for all p | b
    while not all(p ** (N0 * vp(b, p)) >= b ** K for p in ps):
        N0 += 1
    ok(N0 == math.ceil(lam * K - 1e-12), "ceil(lambda_b K)")
    tau = Fr(1, b + 1)
    m1 = b - 1
    cnt = 0
    maxstab = maxrun = 0
    for q in range(1, b ** K + 1):
        if sample and q % sample:
            continue
        for a_ in range(q):
            if math.gcd(a_, q) != 1:
                continue
            r = Fr(a_, q)
            smJ = []
            for J in range(m1):
                y = r - Fr(J, m1)
                cnt += 1
                ok((q * m1) % y.denominator == 0 and y.denominator < b ** (K + 1), "6.1(a)")
                if smooth(y.denominator, ps):
                    smJ.append(J)
                    ok(q % y.denominator == 0, "6.1(b) den(y) | den(r)")
                    i = 0
                    while (b ** i * y).denominator != 1:
                        i += 1
                    ok(i <= N0, "6.1(b) stabilisation")
                    maxstab = max(maxstab, i)
                    for i2 in (N0, N0 + 1, N0 + 3):
                        ok((b ** i2 * r - Fr(J, m1)).denominator == 1, "6.1(b)")
                else:
                    run = 0
                    z = y
                    for i in range(0, 3 * K + 10):
                        dd = dist(z)
                        ok(dd >= Fr(1, y.denominator) and dd > Fr(1, b ** (K + 1)), "6.1(c) lower bound")
                        run = run + 1 if dd < tau else 0
                        ok(run <= K + 1, "6.1(c) recurrence")
                        maxrun = max(maxrun, run)
                        z = b * z
            ok(len(smJ) <= 1, "6.1(d) uniqueness")
            ok((len(smJ) == 1) == smooth((m1 * r).denominator, ps), "6.1(d) existence")
    print("  b=%3d K=%d: %7d pairs (r, J); ceil(lambda_b K) = %d (lambda_b = %.3f); largest stabilisation index %d; "
          "longest run below 1/(b+1): %d (<= K+1)%s" % (b, K, cnt, N0, lam, maxstab, maxrun,
                                                        "  [every %d-th q]" % sample if sample else ""))
kfun = lambda bb: 0.84 - bb ** -4 - bb / (2 * (bb - 1))
ok(kfun(128) >= 1 / 3 + 1e-6 and kfun(64) < 1 / 3, "(tau) at 128 and its failure at 64")
for bb in [128, 129, 200, 1e3, 1e6, 1e30]:
    ok(0.84 / bb - bb ** -5 - 1 / (2 * (bb - 1)) >= 1 / (3 * bb), "(tau) b=%g" % bb)
ok(0.84 * (5.25 + 1) <= 5.25 + 1e-12, "0.84/b <= 1/(b+1) at 5.25")
print("  (tau): k(128) = %.6f >= 1/3, k(64) = %.6f < 1/3; holds at b = 128 ... 1e30" % (kfun(128), kfun(64)))

# =====================================================================================================
print("\n[§7] Lemmas 7.1-7.3: expansions and exact inversion for general P, toy sizes")


def ndigits(x, b):
    w, p = 0, 1
    while p <= x:
        p *= b
        w += 1
    return w


def digs(x, b, w):
    out = []
    for _ in range(w):
        x, dd = divmod(x, b)
        out.append(dd)
    assert x == 0
    return out


def Uexact(N, b):
    u = [Fr(1)]
    for _ in range(N):
        v = [Fr(0)] * (len(u) + b - 1)
        for i, x in enumerate(u):
            if x:
                for dd in range(b):
                    v[i + dd] += x
        u = [x / b for x in v]
    return u


def toy(b, co, nlist, D, label):
    P = lambda n: polyval(co, n)
    w = ndigits(max(P(n) for n in nlist), b)
    vals = [P(n) for n in nlist]
    M = len(vals)
    assert all(0 <= v < b ** w for v in vals)
    npad = sum(1 for v in vals if v < b ** (w - 1))
    Mp = w - 2 * D
    edge = list(range(D)) + list(range(w - D, w))
    mid = list(range(D, w - D))
    dg = [digs(v, b, w) for v in vals]
    sb = [sum(x) for x in dg]
    sedge = [sum(x[i] for i in edge) for x in dg]
    for v, s in zip(vals, sb):
        ok(s % (b - 1) == v % (b - 1), "Lemma 7.1")
    bw = b ** w
    Z = [sum(e_(h * v / bw) for v in vals) / M for h in range(bw)]
    shifts = [[(b ** i * h) % bw for i in range(w)] for h in range(bw)]

    def table(cen):
        return [phi1(j / bw - cen, b) for j in range(bw)]

    err_chi = 0.0
    for _ in range(2):
        th = rng.random()
        tb = table(th)
        direct = sum(e_(th * s) for s in sb) / M
        tot = 0j
        for h in range(bw):
            pr = 1
            for j in shifts[h]:
                pr *= tb[j]
            tot += pr * Z[h]
        err_chi = max(err_chi, abs(direct - tot))
    th = rng.random()
    tb = table(th)
    err_J = 0.0
    for J in range(b - 1):
        xJ = J / (b - 1)
        muJ = phi1(xJ - th, b)
        tJ = table(xJ)
        direct = muJ ** Mp * sum(e_((th - xJ) * se) * e_(J * v / (b - 1)) for se, v in zip(sedge, vals)) / M
        tot = 0j
        for h in range(bw):
            pr = 1
            sh = shifts[h]
            for i in edge:
                pr *= tb[sh[i]]
            for i in mid:
                pr *= muJ * tJ[sh[i]]
            tot += pr * Z[h]
        err_J = max(err_J, abs(direct - tot))
    UM = Uexact(Mp, b)
    smax = w * (b - 1)
    NP = 2 * smax + 3
    chimod = []
    for qq in range(NP):
        th = qq / NP
        tot = 0j
        for J in range(b - 1):
            xJ = J / (b - 1)
            tot += phi1(xJ - th, b) ** Mp * sum(e_((th - xJ) * se) * e_(J * v / (b - 1))
                                                 for se, v in zip(sedge, vals)) / M
        chimod.append(tot)
    err_inv = 0.0
    for s in range(smax + 1):
        lhs = sum(chimod[qq] * e_(-qq * s / NP) for qq in range(NP)) / NP
        rhs = Fr(0)
        for v, se in zip(vals, sedge):
            if (v - s) % (b - 1) == 0 and 0 <= s - se < len(UM):
                rhs += UM[s - se]
        rhs = (b - 1) * rhs / M
        err_inv = max(err_inv, abs(lhs - float(rhs)))
    print("  b=%2d P=%-12s I={%d..%d} w=%d (%2d of %2d values padded) D=%d: |chi - sum| %.1e, max_J |chi_J - sum| "
          "%.1e, Lemma 7.3 error %.1e" % (b, label, nlist[0], nlist[-1], w, npad, M, D, err_chi, err_J, err_inv))
    ok(npad > 0, "padding exercised")
    ok(err_chi < 1e-10 and err_J < 1e-10 and err_inv < 1e-10, "Lemmas 7.2/7.3 b=%d %s" % (b, label))


toy(5, [1, 1, 1], list(range(40)), 1, "n^2+n+1")
toy(7, [3, -1, 0, 2], list(range(10)), 1, "2n^3-n+3")
toy(8, [3, 0, 0, 0, 1], list(range(13)), 1, "n^4+3")
toy(9, [2, 0, 3], list(range(46)), 1, "3n^2+2")
toy(6, [0, 2, 0, 1], list(range(1, 11)), 1, "n^3+2n")
toy(10, [1, 0, 1], list(range(99)), 1, "n^2+1")
toy(6, [0, 0, 0, 1], list(range(5, 13)), 1, "n^3")

# =====================================================================================================
print("\n[§7.4] Lemma 7.4 (b), (c) and the exponents of Proposition 7.5 at extreme parameters")
LN2 = math.log(2)
getcontext().prec = 50


def phiD(x, g):
    x = Decimal(x)
    return x - 3 * g * (x + 4).ln()


X0, X0exact = {}, {}
for d in range(2, 7):
    a, e, c, f = W[d]
    g = 2 * e + f
    lo, hi = Decimal(3 * g - 4), Decimal(10 ** 7)
    ok(phiD(lo, g) < 0, "phi_g(3g-4) < 0")
    for _ in range(200):
        mid = (lo + hi) / 2
        if phiD(mid, g) < 0:
            lo = mid
        else:
            hi = mid
    X0exact[d] = hi
    xu = math.ceil(float(hi) * 100) / 100
    ok(phiD(Decimal(str(xu)), g) > 0 and phiD(Decimal(str(xu)) - Decimal("0.01"), g) < 0, "x0 bracket d=%d" % d)
    X0[d] = xu
ok(phiD(151, 10) < 0, "phi_10(151) < 0")
print("  phi_10(151) = %.4f < 0, so x0(g) > 151 for g >= 10" % float(phiD(151, 10)))


def params(d, A, ap, k0, lam=1.0, L=None):
    a, e, c, f = W[d]
    g = 2 * e + f
    A = Fr(A)
    m0 = cdiv(Fr(9, 5) * A + Fr(2 * ap + k0, 2 * g)) + 4
    K1 = e * m0 + ap + 1
    K2 = f * m0 + k0 + 1
    tau1 = Fr(2 * ap + k0 + 2, 3 * g)
    Y = Fr(m0, 3) + Fr(6, 5) * A + 2 + tau1
    D1 = K1 + K2 + ap + cdiv(Fr(11, 5) * A + Fr(m0, 3)) + 4
    D = D1 + math.ceil(lam * K1 - 1e-12) - K1
    c1 = 17 * Y
    out = dict(a=a, e=e, c=c, f=f, g=g, m0=m0, K1=K1, K2=K2, tau1=tau1, Y=Y, D1=D1, D=D, c1=c1,
               p0=2 * e * m0 + 2 * ap + 1, s0=f * m0 + k0 + 1)
    if L is not None:
        out["Wlow"] = 2 * D + (K1 + 2) * math.ceil(float(c1) * L)
    return out


margins = {}


def upd(k, v):
    if k not in margins or v < margins[k]:
        margins[k] = v


Agrid = [Fr(1), Fr(10001, 10000), Fr(10, 9), Fr(13, 10), Fr(5, 3), Fr(2), Fr(37, 10), Fr(10), Fr(472, 10), Fr(1000),
         Fr(10 ** 6), Fr(10 ** 9)]
ncase = 0
for d in range(2, 7):
    g0 = 2 * W[d][1] + W[d][3]
    a0, c0 = W[d][0], W[d][2]
    for lnb in [X0[d], X0[d] * 1.0001, X0[d] * 1.5, 1e4 * LN2, 1e6, 1e7]:
        if lnb < X0[d]:
            continue
        L = lnb / LN2
        G = lnb + 4
        upd("(K): 1/(3g) - log_b G", 1 / (3 * g0) - math.log(G) / lnb)
        upd("L - (2a+c+4)", L - (2 * a0 + c0 + 4))
        upd("1/15 - log_b 13.62", 1 / 15 - math.log(13.62) / lnb)
        upd("0.05 - log_b(2pi)", 0.05 - math.log(2 * math.pi) / lnb)
        for A in Agrid:
            for ap in sorted({0, 1, 2, 10, 1000, int(L)}):
                for k0 in sorted({1, 2, d + 1, g0}):
                    for lam in (1.0, 2.0, L / 3, L):
                        p = params(d, A, ap, k0, lam, L)
                        D, K1, K2, m0, Y, g = p["D"], p["K1"], p["K2"], p["m0"], p["Y"], p["g"]
                        ncase += 1
                        upd("item 4: D - p0", D - p["p0"])
                        upd("item 4: D - s0", D - p["s0"])
                        upd("item 5: D - (K1+K2) - 9", D - K1 - K2 - 9)
                        upd("item 5: D - ceil(lambda K1)", D - math.ceil(lam * K1 - 1e-12))
                        upd("item 6: D-K2-(A+Y+log_b 2pi)", float(D - K2 - A - Y) - math.log(2 * math.pi) / lnb)
                        upd("item 2: p0+s0 = g m0 + 2a'+k0+2 (0)", -abs(p["p0"] + p["s0"] - (g * m0 + 2 * ap + k0 + 2)))
                        upd("item 7 (0 = exact)", float(Fr(2 * m0, 3) - (Fr(6, 5) * A + Fr(2 * ap + k0, 3 * g) + Fr(8, 3))))
                        upd("item 8: (K1+2)ceil(c1 L) - (K1+2+Y)",
                            float((K1 + 2) * math.ceil(float(p["c1"]) * L) - (K1 + 2 + Y)))
                        for lg in (math.log(G) / lnb, 1 / (3 * g)):
                            es = math.log(13.62) / lnb + 1 + (3 + 2 * ap + k0) * lg - 2 * m0 / 3
                            upd("E_small: (-1.2A-1.5) - exponent", float(-Fr(6, 5) * A - Fr(3, 2)) - es)
                            eb = math.log(12) / lnb + (p["p0"] + p["s0"]) * lg - float(Y)
                            upd("E_big: (-1.2A-1.5) - exponent", float(-Fr(6, 5) * A - Fr(3, 2)) - eb)
print("  %d parameter sets (d, ln b, A, a', kappa0, lambda_b); least margins (each must be >= 0):" % ncase)
for k in sorted(margins):
    print("    %-44s %.6g" % (k, margins[k]))
    ok(margins[k] >= -1e-12, k)
c13 = 4 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3))
ok(c13 <= 13.62 and 17 * 0.04082 >= LN2 and 0.04082 <= -math.log(0.96) and 15 * math.log(13.62) <= 40, "7.5 constants")
print("  4*2^(1/3)/(1-2^(-2/3)) = %.5f <= 13.62; 17*0.04082 = %.5f >= ln 2; ln(1/0.96) = %.7f; 15 ln 13.62 = %.3f"
      % (c13, 17 * 0.04082, -math.log(0.96), 15 * math.log(13.62)))

# =====================================================================================================
print("\n[§8] Lemma 8.1 against exact distributions; eps_U* <= 0.21/N; (8.1)")


def epsU(N):
    return 0.2001 / N + (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N) + \
        0.7237 * math.sqrt(N) * 2.0 ** (1 - N) / (N - 1)


cases = [(64, list(range(4, 41)) + [64, 65, 127]), (65, [4, 5, 9, 33]), (67, [4, 5, 7, 16, 64]), (100, [4, 5, 31]),
         (127, [4, 6, 64]), (128, [4, 5, 33]), (1000, [4, 5, 8]), (4096, list(range(4, 17))), (2 ** 15, [4, 5, 6])]
lo_ratio, hi_ratio = 1e9, 0
for b, Ns in cases:
    distv = [1.0]
    cur = 0
    for N in sorted(Ns):
        while cur < N:
            Lx = len(distv)
            pre = [0.0] * (Lx + 1)
            for i in range(Lx):
                pre[i + 1] = pre[i] + distv[i]
            new = [0.0] * (Lx + b - 1)
            for x in range(Lx + b - 1):
                lo_, hi_ = max(0, x - b + 1), min(Lx - 1, x)
                new[x] = (pre[hi_ + 1] - pre[lo_]) / b
            distv = new
            cur += 1
        cN = N * (b - 1) / 2
        sig = math.sqrt(N * (b * b - 1) / 12)
        fct = sig * math.sqrt(2 * math.pi)
        err = max(abs(fct * distv[x] - math.exp(-(x - cN) ** 2 / (2 * sig * sig))) for x in range(len(distv)))
        ok(err <= epsU(N), "Lemma 8.1 b=%d N=%d" % (b, N))
        lo_ratio, hi_ratio = min(lo_ratio, N * err), max(hi_ratio, N * err)
print("  every x, %d (b, N) cases with b in {64, 65, 67, 100, 127, 128, 1000, 4096, 2^15}: N*error in [%.3f, %.3f]"
      % (sum(len(n) for _, n in cases), lo_ratio, hi_ratio))
for N in range(64, 20000):
    ok(epsU(N) <= 0.21 / N, "eps_U* <= 0.21/N")
k1 = 64 * (1 + 0.7237 * 8) * math.exp(-0.4111 * 64)
k2 = 64 * 0.7237 * 8 * 2.0 ** (-63) / 63
ok(k1 + k2 < 1e-8, "k1 + k2 at N = 64")
ok(0.2 * (4096 / 4095) ** 2 <= 0.2001 and math.pi ** 2 * (1 - 1 / 4096) / 24 >= 0.4111 and
   math.sqrt(math.pi / 6) <= 0.7237 and math.sqrt(math.pi) * math.sqrt(0.4111 * 4) >= 1, "8.1 constants")
print("  eps_U*(N) <= 0.21/N for 64 <= N < 20000; k1(64) + k2(64) = %.2e; constants 0.2001, 0.4111, 0.7237: ok"
      % (k1 + k2))
worst = 0.0
for _ in range(20000):
    g0 = rng.uniform(0.05, 1)
    nm, npl, eps = rng.uniform(0, 0.3), rng.uniform(0, 0.3), rng.uniform(0, 0.02)
    Lo, Hi = g0 * math.exp(-nm) - eps, g0 * math.exp(npl) + eps
    if Lo <= 0:
        continue
    u = -math.log(g0)
    bound = (math.exp(npl) - math.exp(-nm) + 2 * eps * math.exp(u)) / (math.exp(-nm) - eps * math.exp(u))
    for Pp, Uu in [(Lo, Hi), (Hi, Lo)]:
        worst = max(worst, abs(Pp / Uu - 1) / bound)
ok(worst <= 1 + 1e-9, "(8.1)")
print("  (8.1) at the extreme configurations of 20000 random parameter sets: worst |R-1|/bound = %.6f" % worst)

# =====================================================================================================
print("\n[§9] Lemma 9.1 (exact); constants of 9.3, 9.4; exact eps(b,w,s) at extreme parameters")
cases = 0
for b in [5, 6, 7, 8, 9, 10, 12, 13, 16, 27, 30, 67, 125]:
    for co in ([0, 0, 0, 1], [3, -1, 0, 2], [0, 7, -1, 0, 1], [2, 0, 3], [1, 0, 0, 0, 0, 5], [0, 0, b - 1]):
        R = [0] * (b - 1)
        for x in range(b - 1):
            R[polyval(co, x) % (b - 1)] += 1
        for (m1, M) in [(0, 1), (0, 7), (0, 3 * b + 2), (5, 40 * b + 1), (17, 1000)]:
            cnt = [0] * (b - 1)
            for n in range(m1, m1 + M):
                cnt[polyval(co, n) % (b - 1)] += 1
            for s in range(b - 1):
                ok(abs(Fr((b - 1) * cnt[s], M) - R[s]) <= Fr(R[s] * (b - 1), M), "Lemma 9.1")
                if R[s] == 0:
                    ok(cnt[s] == 0, "R_P(s) = 0 => no n")
            cases += 1
print("  Lemma 9.1: %d (b, P, I) cases (composite b included), every s: ok" % cases)
wmin = 1e6 * 60 ** 2
r = 1 / (1 - 1 / 3e7)
ok(r <= 1.0000000334 and 6 * r * (1 + 1e-131) <= 6.0000003 and 6.0000003 * 0.1089 <= 0.6534001 and
   12 * r <= 12.0000006 and 6 * r * 1e-3 <= 0.0061 and 12.0000006 * 1e-3 <= 0.0121 and
   12.0000006 + 0.0061 <= 12.0062 and 0.21 * r <= 0.2100001, "9.3 constants")
num = 12.0000006 * math.exp(0.0121) + 12.0062
epsmax = 0.2100001 * wmin ** -0.3465999
den = 1 - 0.0121 - epsmax
ok(num <= 24.1523 and epsmax <= 1.03e-4 and den >= 0.98779 and 24.1523 / 0.98779 <= 24.451 and
   0.4200002 / 0.98779 <= 0.4252, "9.3 quotient")
print("  9.3: r <= %.10f; numerator coeff %.5f <= 24.1523; eps_U e^u <= %.4e; denominator >= %.5f; "
      "quotient <= %.4f lambda + %.4f w^-1/3" % (r, num, epsmax, den, 24.1523 / 0.98779, 0.4200002 / 0.98779))
w9 = 21 ** (1 / 0.3465999)
ok(w9 <= 6600 and 0.999 * 0.99 / 0.7237 >= 1.36 and 2 / 1.36 <= 1.48 and 6.0000001 * 0.1089 <= 0.6534001, "9.4")
print("  9.4: 0.21/w <= 0.01 w^-0.6534001 iff w >= %.1f (<= 6600); 0.999*0.99/0.7237 = %.4f >= 1.36; "
      "2/1.36 = %.4f <= 1.48" % (w9, 0.999 * 0.99 / 0.7237, 2 / 1.36))


def eps_full(w, D, C):  # b -> infinity limit (b/(b+1), b^2/(b^2-1) -> 1; |error| < 1e-130 for b >= e^151)
    N = w - 2 * D
    rr = w / N
    u = 6 * rr * C * C
    npl = 12 * rr * C * D / math.sqrt(w)
    nmi = npl + 6 * rr * D * D / w
    eU = epsU(N) if N < 1e12 else 0.2001 / N
    dn = math.exp(-nmi) - eU * math.exp(u)
    if dn <= 0:
        return float("inf")
    return (math.expm1(npl) + (-math.expm1(-nmi)) + 2 * eU * math.exp(u)) / dn


worst, nc = 0, 0
for D in [60, 61, 100, 228, 370, 1068, 10 ** 4, 10 ** 6, 10 ** 8, 10 ** 12]:
    for lam in [1e-3, 3e-4, 1e-5]:
        for Cmode in ["0", "1", "2", "max"]:
            C = {"0": 0.0, "1": 1.0, "2": 2.0}.get(Cmode)
            if Cmode == "max":
                C = 1.0
                for _ in range(80):
                    C = 0.33 * math.sqrt(math.log(((C + 1) * D / lam) ** 2))
                C *= 0.999999
            w = ((C + 1) * D / lam) ** 2
            if C > 0.33 * math.sqrt(math.log(w)):
                continue
            val = eps_full(w, D, C)
            simp = 25 * lam + 0.43 * w ** (-1 / 3)
            worst = max(worst, val / simp)
            nc += 1
            ok(val <= simp, "eps D=%g lam=%g C=%g" % (D, lam, C))
print("  exact eps(b, w, s) at |y0| = C b sqrt(w): %d extreme cases (D from 60 to 1e12), worst eps/(25 lambda + "
      "0.43 w^-1/3) = %.4f" % (nc, worst))

# =====================================================================================================
print("\n[§10] Lemma 10.1 (exact); the range conditions of 10.2 on a grid; Lambda(151)")
cnt = 0
for trial in range(400):
    d = rng.randint(2, 5)
    Hc = rng.choice([1, 2, 5, 30])
    co = [rng.randint(-Hc, Hc) for _ in range(d)] + [rng.randint(1, 6)]
    if trial % 5 == 0:
        co[:d] = [-Hc] * d
    if trial % 7 == 0:
        co[d - 1] = Hc
    H = max([1] + [abs(x) for x in co[:d]])
    m0P = (d * H) ** 2
    ell = co[d]
    top = max(m0P * 3 + 1, m0P + 30)
    pm, run = [], None
    for n in range(0, top + 1):
        v = polyval(co, n)
        run = v if run is None else max(run, v)
        pm.append(run)
    for m in list(range(m0P, m0P + 25)) + [top]:
        Pm = polyval(co, m)
        ok(2 * Pm >= ell * m ** d and Pm < 2 * ell * m ** d, "Lemma 10.1(b)")
        ok(pm[m] == Pm, "Lemma 10.1(a)")
        cnt += 1
print("  Lemma 10.1: %d (P, m) cases, d = 2..5, H <= 30, l <= 6: ok" % cnt)
worstD = worstW = worstL = worstD2 = -1e300
for d in range(2, 7):
    g = 2 * W[d][1] + W[d][3]
    for lnb in [X0[d], X0[d] * 1.0000001, 2 * X0[d], 10 * X0[d], 1e7]:
        L = lnb / LN2
        for A in [Fr(1), Fr(1001, 1000), Fr(3, 2), Fr(7), Fr(100), Fr(10 ** 4), Fr(10 ** 6)]:
            x = float(A) * lnb  # ln w, w = b^A
            for ap in sorted({0, 1, 7, int(L)}):
                for lam in (1.0, 2.0, L / 3, L):
                    p = params(d, A, ap, 1, lam, L)
                    worstD = max(worstD, p["D"] / ((1.9 * g + 6.7) * x + 1.645 * g * x * x))
                    worstD2 = max(worstD2, p["D"] / (0.111 * x ** 3), p["D1"] / ((1.9 * g + 6.7) * x),
                                  (p["K1"] + 2) / (1.14 * g * x), float(p["c1"]) / (33.48 * x))
                    worstW = max(worstW, math.log(p["Wlow"]) - x)
                    lnlam = math.log(0.33 * math.sqrt(x) + 1) + math.log(p["D"]) - x / 2
                    worstL = max(worstL, lnlam - math.log(1e-3))
ok(worstD <= 1 and worstD2 <= 1 and worstW < 0 and worstL < 0, "10.2 grid")
print("  grid: max D/((1.9g+6.7)x + 1.645 g x^2) = %.4f; max of D/(0.111x^3), D1/((1.9g+6.7)x), (K1+2)/(1.14gx), "
      "c1/(33.48x) = %.4f; max ln(W_low/w) = %.1f; max ln(lambda/1e-3) = %.1f" % (worstD, worstD2, worstW, worstL))
Lam151 = (0.33 * math.sqrt(151) + 1) * 0.111 * 151 ** 3 * math.exp(-75.5)
ok(Lam151 < 1e-26 and 151 - math.log(4) - 4 * math.log(151) > 0 and math.log(155) >= 5, "10.2 constants")
ok(0.0015 + 3.68 <= 4 and 0.222 / 151 <= 0.0015 and 55.2 / 15 <= 3.68 and 1.14 * 48.4 <= 55.2 and
   1.4427 * 1.14 <= 1.645 and 2.57 / 151 + 1.645 <= 1.663 and 1.663 / 15 <= 0.111 and
   33.48 * 1.4427 + 1 / 151 ** 2 <= 48.4,
   "10.2 arithmetic")
print("  Lambda(151) = %.2e < 1e-26; 151 - ln 4 - 4 ln 151 = %.2f > 0; arithmetic of 10.2: ok" %
      (Lam151, 151 - math.log(4) - 4 * math.log(151)))

# =====================================================================================================
print("\n[§11] B0(d) and the tables of Section 11")
for d in range(2, 7):
    a, e, c, f = W[d]
    g = 2 * e + f
    xe = X0exact[d]
    print("  d=%d g=%5d: x0 = %.6f -> B0(d) <= e^%.2f (rounded up) = 2^%.2f; 2a+c+4 = %d; side conditions: %s"
          % (d, g, float(xe), X0[d], X0[d] / LN2, 2 * a + c + 4,
             "ok" if X0[d] / LN2 > 2 * a + c + 4 and X0[d] > 40 else "FAIL"))
    ok(float(xe) / LN2 > 2 * a + c + 4 and float(xe) > 40 and float(xe) > 151, "B0(d) = e^x0 d=%d" % d)
ok([X0[d] for d in (2, 3, 4, 5, 6)] == [151.38, 946.23, 5650.73, 32060.29, 173188.48], "rounded thresholds")
exp_tab = {2: (13, 38, 60, 15, Fr(901, 10)), 3: (61, 158, 228, 63, Fr(20417, 230)), 4: (253, 806, 1068, 255,
                                                                                       Fr(96441, 1090))}
for d in (2, 3, 4):
    p = params(d, 1, 0, 1)
    row = (p["K1"], p["K2"], p["D"], p["K1"] + 2, p["c1"])
    ok(p["m0"] == 6 and row == exp_tab[d], "table d=%d" % d)
    print("  d=%d A=1 a'=0 k0=1 prime power: m0=%d K1=%d K2=%d D=%d K1+2=%d c1=%.6f 1e6 D^2 = %.6g"
          % (d, p["m0"], *row[:4], float(row[4]), 1e6 * p["D"] ** 2))
lam10 = math.log2(10)
p10 = params(3, 1, 0, 1, lam10)
ok(p10["D"] == 370 and math.ceil(61 * lam10) == 203, "D = 370 for b = 10^j")
getcontext().prec = 60
ln2, ln10 = Decimal(2).ln(), Decimal(10).ln()
c1d = Decimal(20417) / Decimal(230)


def dceil(x):
    return int(x.to_integral_value(rounding="ROUND_CEILING"))


W2 = 2 * 228 + 63 * dceil(c1d * 1366)
W10 = 2 * 370 + 63 * dceil(c1d * 411 * ln10 / ln2)
Wthr = 2 * 228 + 63 * dceil(c1d * Decimal("946.23") / ln2)
ok(W2 == 7639836 and W10 == 7636277 and Wthr == 7634922, "W_low numbers")
ok(1365 * float(ln2) < float(X0exact[3]) <= 1366 * float(ln2) and 410 * float(ln10) < float(X0exact[3]) <=
   411 * float(ln10), "least powers of 2 and 10 above B0(3)")
print("  d=3: D = 370 at b = 10^j; W_low(1) = %d at b = 2^1366, %d at b = 10^411, %d at b = e^946.23 (D = 228)"
      % (W2, W10, Wthr))
print("  1e6 * 370^2 = %.4g" % (1e6 * 370 ** 2))
Dmax = 0
for k in range(0, 5001):
    A = 1 + Fr(k, 50)
    p = params(3, A, 0, 1)
    ok(p["D"] <= Fr(676, 10) * A + Fr(1901, 10), "D(A) <= 67.6A + 190.1")
    Dmax = max(Dmax, float(p["D"] - Fr(676, 10) * A))
print("  d=3, a'=0, k0=1, prime power: max_A (D(A) - 67.6A) = %.3f <= 190.1 on A in [1, 101] step 1/50" % Dmax)

print("\nelapsed %.1f s; %s" % (time.time() - T0, "ALL OK" if not FAIL else "FAILURES: %d" % len(FAIL)))
if FAIL:
    raise SystemExit(1)
