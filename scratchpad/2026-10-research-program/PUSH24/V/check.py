#!/usr/bin/env python3
"""check.py for PUSH24/V/PROOF.md.   run:  nice -n 19 timeout 300 python3 -I check.py > check_out.txt

Exact or high-precision tests of every lemma of PROOF.md that can be tested at small parameters, and of every
numerical inequality.  Sections are named as PROOF.md cites them: F, C, X, L, P, Q, M, K, S, G, V.
Exit code 0 only if every check passes.  Standard library only, one thread.
Evidence only: nothing here is a premise of a proof.
"""
import sys, math, cmath, random, time
from fractions import Fraction
from decimal import Decimal, getcontext
from itertools import product

getcontext().prec = 60
getcontext().Emax = 10 ** 17
if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)
T0 = time.time()
FAILS = []
NCHECK = 0


def check(name, cond, detail=""):
    global NCHECK
    NCHECK += 1
    if not cond:
        FAILS.append(name)
        print(f"  FAIL {name} {detail}")


def section(s):
    print(f"\n== {s}  (t = {time.time()-T0:.1f} s)")


def e(x):
    return cmath.exp(2j * math.pi * x)


def dist(x):
    return abs(x - round(x))


def iroot_floor(x, r):
    if x < 2:
        return x
    g = 1 << ((x.bit_length() + r - 1) // r)
    while True:
        y = ((r - 1) * g + x // g ** (r - 1)) // r
        if y >= g:
            return g
        g = y


def iroot_ceil(x, r):
    f = iroot_floor(x, r)
    return f if f ** r == x else f + 1


def length(N, b):
    l = 0
    while N:
        N //= b
        l += 1
    return l


def countvec(n, b):
    v = [0] * b
    for N in (n * n, n ** 3):
        while N:
            N, d = divmod(N, b)
            v[d] += 1
    return v


def classes(b, L):
    """(N1, M, w2, w3) for i = 0..3 (Lemma 1.1), by exact integer roots"""
    x = [b ** (L - 1), iroot_ceil(b ** (3 * L - 2), 3), iroot_ceil(b ** (2 * L - 1), 2),
         iroot_ceil(b ** (3 * L - 1), 3), b ** L]
    ws = [(2 * L - 1, 3 * L - 2), (2 * L - 1, 3 * L - 1), (2 * L, 3 * L - 1), (2 * L, 3 * L)]
    return [(x[i], x[i + 1] - x[i], ws[i][0], ws[i][1]) for i in range(4)]


def feasible_closed(b, k):
    return (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)


# ---------------------------------------------------------------------------------------------------------
section("F  Theorem F: lattice conditions, lengths, the closed form of KFeasible")
for b in range(2, 13):
    for n in range(1, 2500):
        v = countvec(n, b)
        l2, l3 = length(n * n, b), length(n ** 3, b)
        L = length(n, b)
        ok = sum(v) == l2 + l3 and (b == 2 or (sum(c * x for c, x in enumerate(v)) - n * n - n ** 3) % (b - 1) == 0)
        ok = ok and (l2 + l3) in (5 * L - 3, 5 * L - 2, 5 * L - 1, 5 * L) and (l2 + l3) % 5 != 1
        if not ok:
            check(f"F(a,b) b={b} n={n}", False)
            break
    else:
        check(f"F(a,b) b={b}", True)
# (c) for b >= 4096 against the definition (one n for both conditions), exact big integers
nF = 0
for b in (4096, 4097, 4098, 4099, 4101, 5003, 6561, 8191):
    for k in range(1, 5):
        w = k * b
        t = (k * (b * (b - 1) // 2)) % (b - 1)
        brute = False
        if w % 5 != 1:
            L = -(-w // 5)
            i = w - (5 * L - 3)
            N1, M, w2, w3 = classes(b, L)[i]
            # the class really is the set of roots of total length w (ends and neighbours)
            for n, inside in ((N1, True), (N1 + M - 1, True), (N1 - 1, False), (N1 + M, False)):
                tot = (b ** (w2 - 1) <= n * n < b ** w2) and (b ** (w3 - 1) <= n ** 3 < b ** w3)
                check(f"F(c) class ends b={b} k={k}", tot == inside)
            check(f"F(c) M >= 2 b^(L-1) b={b} k={k}", M >= 2 * b ** (L - 1) and L >= 2)
            r0 = N1 % (b - 1)
            for s in range(min(M, b - 1)):
                r = (r0 + s) % (b - 1)
                if (r * r + r ** 3 - t) % (b - 1) == 0:
                    brute = True
                    break
        check(f"F(c) closed form b={b} k={k}", brute == feasible_closed(b, k), f"brute={brute}")
        nF += 1
print(f"  closed form of KFeasible against the definition: {nF} pairs (b, k), b in 4096..8191")
# the explicit r of the proof for b = 1 (mod 4), k odd
for b in range(5, 4000, 4):
    a = 0; m = b - 1
    while m % 2 == 0:
        m //= 2; a += 1
    # r = -1 + 2^(a-1) mod 2^a, r = 0 mod m
    r = next(r for r in range(0, b - 1, m) if r % (2 ** a) == (2 ** (a - 1) - 1) % (2 ** a))
    if (r * r * (r + 1) - (b - 1) // 2) % (b - 1) != 0:
        check(f"F(c) explicit r b={b}", False); break
else:
    check("F(c) explicit r, b = 1 mod 4 up to 4000", True)
for b in range(3, 4000, 4):
    if any((r * r * (r + 1) - (b - 1) // 2) % (b - 1) == 0 for r in range(b - 1)):
        check(f"F(c) b = 3 mod 4 has no r, b={b}", False); break
else:
    check("F(c) b = 3 mod 4: (b-1)/2 is not a value, b up to 4000", True)

# ---------------------------------------------------------------------------------------------------------
section("C  Lemma 1.1 (b): the size facts of a class, b >= 4096")
for b in (4096, 4097, 5000, 10 ** 4, 65537, 2 ** 20 + 7, 2 ** 64 + 13):
    for L in (2, 3, 4, 7):
        for i, (N1, M, w2, w3) in enumerate(classes(b, L)):
            ok = M >= 2 * b ** (L - 1) and N1 <= M and b ** w2 <= b * b * M * M and b ** w3 <= b * b * M ** 3
            ok = ok and b ** (w2 - 1) <= N1 * N1 and (N1 + M - 1) ** 2 < b ** w2
            ok = ok and b ** (w3 - 1) <= N1 ** 3 and (N1 + M - 1) ** 3 < b ** w3
            check(f"C b={b} L={L} i={i}", ok)

# ---------------------------------------------------------------------------------------------------------
section("X  Lemma 2.1 and Lemma 2.2 at toy size")
random.seed(1)


def lf(f, b, x):
    return sum(f[a] * e(-a * x) for a in range(b)) / b


def Fhat(f, b, w, D=None):
    """F^_w(h) for all h < b^w; with D: the middle factors replaced by mu*phi"""
    mu = sum(f) / b
    one = [1.0] * b
    out = []
    for h in range(b ** w):
        p = 1.0 + 0j
        for i in range(w):
            x = (b ** i) * h / b ** w
            if D is not None and D <= i < w - D:
                p *= mu * lf(one, b, x)
            else:
                p *= lf(f, b, x)
        out.append(p)
    return out


for (b, w, D) in ((3, 4, 1), (4, 3, 1), (3, 5, 2), (5, 3, 1)):
    f = [e(random.random()) for _ in range(b)]
    mu = sum(f) / b
    F = Fhat(f, b, w); Fm = Fhat(f, b, w, D)
    worst = 0.0
    for N in range(b ** w):
        digs = [(N // b ** i) % b for i in range(w)]
        lhs1 = 1.0 + 0j
        for d_ in digs:
            lhs1 *= f[d_]
        lhs2 = mu ** (w - 2 * D)
        for i in list(range(D)) + list(range(w - D, w)):
            lhs2 *= f[digs[i]]
        rhs1 = sum(F[h] * e(h * N / b ** w) for h in range(b ** w))
        rhs2 = sum(Fm[h] * e(h * N / b ** w) for h in range(b ** w))
        worst = max(worst, abs(lhs1 - rhs1), abs(lhs2 - rhs2))
    check(f"X Lemma 2.1 b={b} w={w} D={D}", worst < 1e-9, f"worst={worst:.2e}")
# Lemma 2.2 for base 3, the class C_3(2) = {7, 8} (w2 = 4, w3 = 6), D = 1, residues t = 0, 1
b = 3; L = 2
N1, M, w2, w3 = classes(b, L)[3]
check("X class C_3(2) of base 3", (N1, M, w2, w3) == (7, 2, 4, 6))
D = 1
f = [e(random.random()) for _ in range(b)]
mu = sum(f) / b
F2, F2m, F3, F3m = Fhat(f, b, w2), Fhat(f, b, w2, D), Fhat(f, b, w3), Fhat(f, b, w3, D)
roots = [N1 + s for s in range(M)]
for t in range(b - 1):
    lhs = 0j
    for n in roots:
        if (n * n + n ** 3 - t) % (b - 1):
            continue
        d2 = [(n * n // b ** i) % b for i in range(w2)]; d3 = [(n ** 3 // b ** i) % b for i in range(w3)]
        full = 1.0 + 0j
        for d_ in d2 + d3:
            full *= f[d_]
        edge = mu ** (w2 + w3 - 4 * D)
        for i in list(range(D)) + list(range(w2 - D, w2)):
            edge *= f[d2[i]]
        for i in list(range(D)) + list(range(w3 - D, w3)):
            edge *= f[d3[i]]
        lhs += full - edge
    rhs = 0j
    for j in range(b - 1):
        # sum_h Delta(h) Z_j(h), Z_j = (1/M) sum_n e(j(n^2+n^3)/(b-1)) e(h2 n^2/b^w2) e(h3 n^3/b^w3)
        tot = 0j
        for n in roots:
            a2 = sum(F2[h] * e(h * n * n / b ** w2) for h in range(b ** w2))
            a2m = sum(F2m[h] * e(h * n * n / b ** w2) for h in range(b ** w2))
            a3 = sum(F3[h] * e(h * n ** 3 / b ** w3) for h in range(b ** w3))
            a3m = sum(F3m[h] * e(h * n ** 3 / b ** w3) for h in range(b ** w3))
            tot += e(j * (n * n + n ** 3) / (b - 1)) * (a2 * a3 - a2m * a3m) / M
        rhs += e(-j * t / (b - 1)) * tot
    rhs *= M / (b - 1)
    check(f"X Lemma 2.2 base 3, t={t}", abs(lhs - rhs) < 1e-9, f"|diff|={abs(lhs-rhs):.2e}")

# ---------------------------------------------------------------------------------------------------------
section("L  Lemmas 3.1-3.4: local facts")


def env(a, b):
    m = min(a, b - a)
    return 1.0 if m <= 1 else 1.0 / (2 * (m - 1))


random.seed(2)
worst_ratio = 0.0
for b in (8, 16, 64, 257):
    grid = 24
    one = [1.0] * b
    # the core's envelope for the uniform factor (quoted lemmas): |phi(t)| <= env(a) on the a-th cell, sum <= ln b + 4
    ok = True
    for a in range(b):
        for s in range(grid):
            t = (a + s / grid) / b
            if abs(lf(one, b, t)) > env(a, b) + 1e-12:
                ok = False
    check(f"L quoted envelope |phi| <= env, b={b}", ok)
    check(f"L quoted sum env <= ln b + 4, b={b}", sum(env(a, b) for a in range(b)) <= math.log(b) + 4)
    kinds = []
    kinds.append(("generic", [e(random.random()) for _ in range(b)]))
    kinds.append(("small", [e(0.02 * (random.random() - 0.5)) for _ in range(b)]))
    fj = [1.0 + 0j] * b
    for c in random.sample(range(b), 2):
        fj[c] = e(random.random())
    kinds.append(("two free digits", fj))
    for name, f in kinds:
        p = [f[a] - 1 for a in range(b)]
        S = math.sqrt(sum(abs(x) ** 2 for x in p))
        supe = 0.0; sumstar = 0.0
        for a in range(b):
            m = 0.0
            for s in range(grid + 1):
                x = (a + s / grid) / b
                m = max(m, abs(sum(p[c] * e(-c * x) for c in range(b)) / b))
            sumstar += m; supe = max(supe, m)
        check(f"L Lemma 3.1(a) b={b} {name}", supe <= S / math.sqrt(b) + 1e-12)
        check(f"L Lemma 3.1(b) b={b} {name}", sumstar <= (1 + 2 * math.pi) * S + 1e-12,
              f"sum={sumstar:.3f} bound={(1+2*math.pi)*S:.3f}")
        if S > 0:
            worst_ratio = max(worst_ratio, sumstar / S)
print(f"  largest (sum of cell suprema)/S found: {worst_ratio:.3f}  (Lemma 3.1 (b) allows 1 + 2 pi = {1+2*math.pi:.3f})")
for b in list(range(8, 60)) + [100, 257, 1000]:
    thr = 1 / (b + 1) - 1 / b ** 3
    one = [1.0] * b
    m = 0.0
    for s in range(2001):
        x = thr + (0.5 - thr) * s / 2000
        m = max(m, abs(lf(one, b, x)))
    check(f"L Lemma 3.2 sup |phi| <= 6/7, b={b}", m <= 6 / 7, f"sup={m:.4f}")
    check(f"L Lemma 3.2 threshold >= 2/(3b), b={b}", thr >= 2 / (3 * b))
check("L constants (1+2pi)*2 <= 15 and (1+2pi)*2pi <= 46",
      (1 + 2 * math.pi) * 2 <= 15 and (1 + 2 * math.pi) * 2 * math.pi <= 46)
check("L 6/7 + 3/70 = 9/10", Fraction(6, 7) + Fraction(3, 70) == Fraction(9, 10))
# Lemma 3.4 on random theta
for b in (16, 100, 1000):
    for (R0, j) in ((1, 0), (12, 0), (3, 2), (50, 5)):
        rho0 = R0 / (46 * math.sqrt(b - 1))
        th = [0.0] * b
        idx = list(range(b - 1))
        random.shuffle(idx)
        for c in idx[:j]:
            th[c] = random.random() - 0.5
        for c in idx[j:]:
            th[c] = rho0 * random.choice((-1, 1))
        S = math.sqrt(sum(abs(e(x) - 1) ** 2 for x in th))
        check(f"L Lemma 3.4 b={b} R0={R0} j={j}", (1 + 2 * math.pi) * S <= 15 * math.sqrt(j) + R0 + 1e-9)

# ---------------------------------------------------------------------------------------------------------
section("P  Lemma 4.1, Lemma 4.2, Proposition 4.3, Step 5: the numbers (Decimal, 60 digits)")


def Lstar(c):
    L = 1
    while (L + 5 + c) ** 447 > 2 ** L:
        L += 1
    return L


def cj(j):
    s = math.isqrt(j)
    return 15 * (s if s * s == j else s + 1)


table = {(1, 0): 5562, (12, 0): 5564, (1, 1): 5564, (12, 1): 5566, (100, 0): 5575, (1, 100): 5582}
for (R0, j), val in table.items():
    got = Lstar(R0 + cj(j))
    check(f"P L* for R0={R0}, j={j}", got == val, f"got {got}")
    # monotonicity (g): holds for the next 3000 values of L
    c = R0 + cj(j)
    check(f"P (g) monotone R0={R0} j={j}", all((L + 5 + c) ** 447 <= 2 ** L for L in range(got, got + 3000, 7)))
for L in (6000, 10000):
    R0 = int(2 ** (L / 447)) - L - 5
    while (L + 5 + R0) ** 447 > 2 ** L:
        R0 -= 1
    while (L + 5 + R0 + 1) ** 447 <= 2 ** L:
        R0 += 1
    print(f"  largest admissible R0 at b = 2^{L}, j = 0: {R0}   (Delta/(b-1) = {46/R0:.3e})")
    check(f"P max R0 at 2^{L}", R0 == (4976 if L == 6000 else R0) and R0 > 0)
# (a) bootstrap
check("P (a) 6^447 > 2^1155", 6 ** 447 > 2 ** 1155)
check("P (a) 1161 > 2^10, 4476 > 2^12, 3^433 >= 2^451", 1161 > 2 ** 10 and 4476 > 2 ** 12 and 3 ** 433 >= 2 ** 451)
check("P (a) ln b >= 3718 and 1.442696 ln b + 1 <= 1.443 ln b at b = 2^5364",
      5364 * math.log(2) > 3718 and 1.442696 * 3718 + 1 <= 1.443 * 3718)
check("P (g) e^(447/645) < 2", math.exp(447 / 645) < 2)
check("P constants", 37549 * 1.443 <= 54184 and 4 * 54184 == 216736 and 4 * 216800 ** 2 < 1.8801e11
      and 25 * 1.8801e11 <= 4.71e12 and 37549 * 4253 <= 1.597e8 and 1.6e8 / 3718 <= 43035
      and 0.10536 * 4253 >= 448.09 and math.log(10 / 9) > 0.10536 and 5365 * 37548 - 103704 >= 2e8)
LN2 = Decimal(2).ln()
LN109 = (Decimal(10) / 9).ln()
PI = Decimal("3.14159265358979323846264338327950288419716939937510582097494")
for (R0, j) in ((1, 0), (12, 0), (1, 1), (100, 0)):
    for Lb in (table[(R0, j)], table[(R0, j)] + 1, 6000, 20000):
        Gn = Lb + 5 + R0 + cj(j)
        if Gn ** 447 > 2 ** Lb:
            continue
        b = 1 << Lb                         # exact integer, b = 2^Lb
        bD = Decimal(2) ** Lb
        lnb = Lb * LN2
        log_b = lambda x: x.ln() / lnb
        lGn = log_b(Decimal(Gn))
        for kexp in (4, 5, 17, 1000):       # k = b^kexp, so lambda = log_b(kb) = kexp + 1 is an integer
            lam = kexp + 1
            lnkb = lam * lnb
            Y0 = 4 + (b - 1) * lam          # exact: the least Y0 with b^Y0 >= b^4 (kb)^(b-1)
            tag = f"R0={R0} j={j} b=2^{Lb} k=b^{kexp}"
            check(f"P (b) {tag}", Y0 <= 5 + (b - 1) * lam and Y0 <= b * lam and b ** 4 * (b ** lam) ** 1 <= b ** 9999
                  and Y0 >= 4 + 5 * (b - 1))
            K1 = 37548 * Y0 + 2; K2 = 103704 * Y0 + 3
            Dd = K1 * (Lb + 1)              # exact integers
            check(f"P (c) {tag}", Decimal(Dd) / bD <= 54184 * lnkb and Dd >= 37548 * Y0 >= b - 1)
            z = (Decimal(4 * Dd) + 46 * Decimal(b - 1) / R0) / bD            # (4D + Delta)/b
            check(f"P (d) {tag}", 4 * z * z <= Decimal("1.8801e11") * lnkb ** 2
                  and Decimal("1.8801e11").ln() + 2 * lnb + 2 * lnkb.ln() <= kexp * lnb)
            # (e): w2 >= 2kb/5 - 1 >= 2D + (K1+2)(4253 Y0 ln b + 1); both sides divided by b^2
            w2min_b2 = Decimal(2) / 5 * Decimal(2) ** (Lb * (kexp - 1)) - 1 / (bD * bD)
            rhs_b2 = Decimal(2 * Dd) / bD / bD + (Decimal(K1 + 2) / bD) * ((4253 * Decimal(Y0) * lnb + 1) / bD)
            check(f"P (e) {tag}", w2min_b2 >= rhs_b2)
            check(f"P (f) {tag}", Dd - K2 >= 449 * Y0 + 4)
            check(f"P (H3),(H5) {tag}", K2 + 2 <= Dd and 2 * K1 + 1 <= Dd and K2 + 1 <= Dd)
            # Proposition 4.3, with the common power b^(-Y0) divided out
            check(f"P E_small <= b^(1-Y0)/2 {tag}", 451 * LN2 / lnb + 14 * lGn <= 1)
            # eta_w <= b^(-447 Y0 - 2).  First term: 3 pi (w-2D) b^(K2-D) <= b^(1 + lam + K2 - D) and a factor 2
            check(f"P eta, first term {tag}", 2 + lam + K2 - Dd <= -447 * Y0 - 2 and log_b(6 * PI) <= 1)
            # second term: 2 (9/10)^nu <= b^(-447 Y0 - 2)/2 with nu >= (w2 - 2D)/(K1+2) - 1; divided by b
            nu_b = (w2min_b2 - Decimal(2 * Dd) / bD / bD) * (bD / Decimal(K1 + 2)) - 1 / bD
            check(f"P eta, second term {tag}", nu_b * LN109 >= ((447 * Decimal(Y0) + 2) * lnb + 2 * LN2) / bD
                  and nu_b >= 4253 * Decimal(Y0) * lnb / bD)
            check(f"P E_big <= b^(-Y0)/2 {tag}", log_b(Decimal(8)) + 14 * lGn - 2 <= -LN2 / lnb)
            # Step 5 of Theorem V: b^Y0 > 2 b^2 (q+5) (8 rho0/pi^2)^q (kb)^(b-1), q = b-1-j; b^(4+(b-1)lam) divided out
            q = b - 1 - j
            rho0 = Decimal(R0) / (46 * Decimal(b - 1).sqrt())
            check(f"P Step 5 {tag}", 2 > log_b(2 * Decimal(q + 5)) + Decimal(q) * log_b(8 * rho0 / PI ** 2)
                  and rho0 < Decimal("0.5") and 8 * rho0 / PI ** 2 < 1 and 2 * (q + 5) <= b * b)
            # Theorem R, Step 4:  k >= 4 b^2 ln(kb) + 6 b,  8D <= kb
            check(f"P Thm R Step 4 {tag}", kexp * lnb >= (4 * lnkb + 6 / bD).ln() + 2 * lnb
                  and Decimal(8 * Dd) / bD <= Decimal(2) ** (Lb * kexp))
print(f"  parameter inequalities evaluated at b = 2^L*, 2^(L*+1), 2^6000, 2^20000 and k = b^4, b^5, b^17, b^1000")
# the monotonicity used in (d): x / ln^2 x increasing for x >= e^2
xs = [math.e ** 2 * 1.0001 ** i for i in range(0, 200000, 97)]
check("P x/ln^2 x increasing on a grid", all(xs[i] / math.log(xs[i]) ** 2 <= xs[i + 1] / math.log(xs[i + 1]) ** 2
                                              for i in range(len(xs) - 1)))

# ---------------------------------------------------------------------------------------------------------
section("Q  the quoted (Q2), (Q3) with exact integers, b = 2^L*, X a power of two")


def clog2pow(num_exp, plus_one, Lb):
    """clog_b(2^num_exp (+1 if plus_one)) for b = 2^Lb"""
    if plus_one:
        return num_exp // Lb + 1
    return -(-num_exp // Lb)


for (R0, j) in ((1, 0), (12, 1)):
    Lb = table[(R0, j)]
    Gn = Lb + 5 + R0 + cj(j)
    for x in (0, 1, 7, Lb, 3 * Lb + 5, 10 ** 6 * Lb, 10 ** 12):
        t = 447 * x                                    # T = 2^t = X^447, X = 2^x
        sig = (clog2pow(1 + 2 * (257 + Lb + 84 * t), False, Lb) + clog2pow(1 + 710 + 2 * Lb + 232 * t, True, Lb)
               + clog2pow(1 + 2 * (31 + Lb + 10 * t), False, Lb) + clog2pow(1 + 74 + 2 * Lb + 26 * t, True, Lb))
        # (Q2): Gn^sig <= Gn^14 * X^446  <=>  (sig - 14) * log2(Gn) <= 446 x
        check(f"Q (Q2) R0={R0} j={j} X=2^{x}", (sig - 14) * Decimal(Gn).ln() / LN2 <= 446 * x)
# (Q3) algebra with exact rationals
for (Bq, Gq, s_, r_, j_) in ((Fraction(7), Fraction(3), 20, 2, 0), (Fraction(5, 2), Fraction(2), 17, 3, 4)):
    hyp = Gq ** s_ <= Gq ** 14 * (Bq * 2 ** (j_ + 1)) ** r_
    con = 8 * Gq ** s_ / (Bq * 2 ** j_) ** (r_ + 1) <= 2 ** (r_ + 3) * Gq ** 14 / Bq * Fraction(1, 2) ** j_
    check("Q (Q3) instance", (not hyp) or con)

# ---------------------------------------------------------------------------------------------------------
section("M  Lemma 5.1: the multinomial, exact rationals")


def compositions(N, b):
    if b == 1:
        yield (N,)
        return
    for x in range(N + 1):
        for rest in compositions(N - x, b - 1):
            yield (x,) + rest


for (b, k, D) in ((3, 12, 2), (4, 9, 1), (5, 6, 1), (2, 30, 3), (3, 40, 1)):
    Np = k * b - 4 * D
    P0 = Fraction(math.factorial(Np) * k ** (4 * D), math.factorial(k) ** b * b ** Np)
    ok_id = ok_up = ok_lo = True
    tot = Fraction(0)
    for y in compositions(Np, b):
        mult = Fraction(math.factorial(Np), math.prod(math.factorial(x) for x in y) * b ** Np)
        tot += mult
        i = [k - x for x in y]
        tau = [Fraction(math.factorial(k), math.factorial(k - ii) * 1) / Fraction(k) ** ii for ii in i]
        if mult != P0 * math.prod(tau):
            ok_id = False
        if any(t_ > 1 or t_ <= 0 for t_ in tau):
            ok_up = False
        for ii, t_ in zip(i, tau):
            if abs(ii) <= k and t_ < 1 - Fraction(ii * ii, k):
                ok_lo = False
        s2 = sum(ii * ii for ii in i)
        if s2 <= k and mult < P0 * (1 - Fraction(s2, k)):
            ok_lo = False
    check(f"M identity Mult = P0 prod tau, b={b} k={k} D={D}", ok_id and tot == 1)
    check(f"M tau <= 1, b={b} k={k} D={D}", ok_up)
    check(f"M lower bounds, b={b} k={k} D={D}", ok_lo)
    if 4 * D >= b - 1:
        check(f"M P0 >= (kb)^-(b-1), b={b} k={k} D={D}", P0 >= Fraction(1, (k * b) ** (b - 1)))

# ---------------------------------------------------------------------------------------------------------
section("K  Lemmas 6.1, 6.2: the kernel")


def gker(x, rho):
    den = 1 - 4 * rho * rho * x * x
    if abs(den) < 1e-9:
        return rho / 2          # the limit at x = 1/(2 rho)
    return (2 * rho / math.pi) * math.cos(math.pi * rho * x) / den


def simpson(fun, a, b_, n=2000):
    h = (b_ - a) / n
    s = fun(a) + fun(b_)
    for i in range(1, n):
        s += fun(a + i * h) * (4 if i % 2 else 2)
    return s * h / 3


for rho in (0.1, 0.3, 0.45):
    cfun = lambda th: math.cos(math.pi * th / rho)
    sfun = lambda th: (math.pi / rho) * math.sin(math.pi * th / rho)
    for x in (0.0, 1.0, 2.5, 7.0, 1 / (2 * rho)):
        gq = simpson(lambda th: cfun(th) * math.cos(2 * math.pi * x * th), -rho / 2, rho / 2)
        check(f"K closed form of g, rho={rho} x={x:.3f}", abs(gq - gker(x, rho)) < 1e-7, f"{gq} vs {gker(x, rho)}")
        # (a): 2 pi i x g(x) = int s e(x th)  (the integral is purely imaginary: s is odd)
        sq = simpson(lambda th: sfun(th) * math.sin(2 * math.pi * x * th), -rho / 2, rho / 2)
        check(f"K 6.1(a) rho={rho} x={x:.3f}", abs(2 * math.pi * x * gq - sq) < 1e-6)
    # (c): sums over the integers, with the tails estimated from |g(x)| <= (2 rho/pi)/(4 rho^2 x^2 - 1)
    X = 200000
    s0 = sum(gker(x, rho) ** 2 for x in range(-X, X + 1))
    s2 = sum(x * x * gker(x, rho) ** 2 for x in range(-X, X + 1))
    tail2 = 2 * (2 * rho / math.pi) ** 2 / (16 * rho ** 4) / X * 1.01     # sum_{|x|>X} x^2 g^2 <= this
    check(f"K 6.1(c) sum kappa1 = rho/2, rho={rho}", abs(s0 - rho / 2) < 1e-9, f"{s0} vs {rho/2}")
    check(f"K 6.1(c) sum x^2 kappa1 = 1/(8 rho), rho={rho}", s2 <= 1 / (8 * rho) + 1e-9 and s2 + tail2 >= 1 / (8 * rho),
          f"{s2} (+ tail <= {tail2:.2e}) vs {1/(8*rho)}")
    # (b): K = c*c in closed form, its transform, and the L1 bounds
    Kf = lambda th: 0.5 * ((rho - abs(th)) * math.cos(math.pi * th / rho) + (rho / math.pi) * math.sin(math.pi * abs(th) / rho)) \
        if abs(th) <= rho else 0.0
    for th in (0.0, 0.3 * rho, -0.8 * rho):
        lo, hi = max(-rho / 2, th - rho / 2), min(rho / 2, th + rho / 2)
        conv = simpson(lambda u: cfun(u) * cfun(th - u), lo, hi)
        check(f"K K = c*c closed form, rho={rho} th={th:.3f}", abs(conv - Kf(th)) < 1e-8)
    for x in (0.0, 1.0, 3.0):
        tr = simpson(lambda th: Kf(th) * math.cos(2 * math.pi * x * th), -rho, rho)
        check(f"K kappa1 = transform of K, rho={rho} x={x}", abs(tr - gker(x, rho) ** 2) < 1e-7)
    check(f"K int |K| <= (2 rho/pi)^2, rho={rho}", simpson(lambda th: abs(Kf(th)), -rho, rho) <= (2 * rho / math.pi) ** 2 + 1e-9)
    check(f"K int|c| = 2 rho/pi, int|s| = 2, int c^2 = rho/2, int s^2 = pi^2/(2 rho), rho={rho}",
          abs(simpson(lambda th: abs(cfun(th)), -rho / 2, rho / 2) - 2 * rho / math.pi) < 1e-8
          and abs(simpson(lambda th: abs(sfun(th)), -rho / 2, rho / 2) - 2) < 1e-6
          and abs(simpson(lambda th: cfun(th) ** 2, -rho / 2, rho / 2) - rho / 2) < 1e-8
          and abs(simpson(lambda th: sfun(th) ** 2, -rho / 2, rho / 2) - math.pi ** 2 / (2 * rho)) < 1e-6)
    # Lemma 6.2 for q = 1, 2 by direct summation
    for q in (1, 2):
        D2 = q / rho ** 2
        Sig0 = (q / (2 * rho ** 2)) * (rho / 2) ** q
        Xq = 20000 if q == 1 else 300
        kap = {x: gker(x, rho) ** 2 for x in range(-Xq, Xq + 1)}
        tot = 0.0; neg = 0.0; posout = 0.0
        for v in product(range(-Xq, Xq + 1), repeat=q):
            Qv = sum(x * x for x in v) + sum(v) ** 2
            kv = 1.0
            for x in v:
                kv *= kap[x]
            psi = (D2 - Qv) * kv
            tot += psi
            if psi < 0:
                neg -= psi
            elif Qv >= D2 and psi > 0:
                posout += psi
        # truncation error of the Q*kappa part: about 2q * (tail of x^2 kappa1) * (rho/2)^(q-1)
        trunc = 2 * q * (2 * (2 * rho / math.pi) ** 2 / (16 * rho ** 4) / Xq * 1.05) * (rho / 2) ** (q - 1) + 1e-9
        check(f"K 6.2(c) sum Psi = Sigma0, rho={rho} q={q}", Sig0 - 1e-9 <= tot <= Sig0 + trunc,
              f"{tot:.6f} vs {Sig0:.6f} (truncation <= {trunc:.2e})")
        check(f"K 6.2(c) sum Psi^- <= Sigma0, rho={rho} q={q}", neg <= Sig0 + 1e-9)
        check(f"K 6.2(a) Psi > 0 only inside, rho={rho} q={q}", posout == 0.0)
    # Lemma 6.2 (b) for q = 1: Psi^ = D2*K - 2*K2, K2 = -(1/4pi^2) s*s; its L1 norm and its transform
    D2 = 1 / rho ** 2

    def K2f(th):
        lo, hi = max(-rho / 2, th - rho / 2), min(rho / 2, th + rho / 2)
        if hi <= lo:
            return 0.0
        return -simpson(lambda u: sfun(u) * sfun(th - u), lo, hi, 200) / (4 * math.pi ** 2)
    npts = 400
    ths = [-rho + 2 * rho * i / npts for i in range(npts + 1)]
    vals = [D2 * Kf(th) - 2 * K2f(th) for th in ths]
    hstep = 2 * rho / npts
    l1 = sum(abs(v) for v in vals) * hstep
    bound = (2 * rho / math.pi) ** 2 * 1 * 6 / (4 * rho ** 2)
    check(f"K 6.2(b) L1 norm of Psi^, q=1, rho={rho}", l1 <= bound, f"{l1:.4f} <= {bound:.4f}")
    for v in (0, 1, 2, 5):
        tr = sum(vals[i] * math.cos(2 * math.pi * v * ths[i]) for i in range(npts + 1)) * hstep
        psi = (D2 - 2 * v * v) * gker(v, rho) ** 2
        check(f"K 6.2(b) Psi = transform, q=1, rho={rho} v={v}", abs(tr - psi) < 2e-3 * max(1.0, abs(psi)) + 2e-4,
              f"{tr:.6f} vs {psi:.6f}")
check("K algebra of 6.2(b): 1 + 1/2 + (q-1)/4 = (q+5)/4", all(Fraction(1) + Fraction(1, 2) + Fraction(q - 1, 4) == Fraction(q + 5, 4)
                                                               for q in range(1, 50)))

# ---------------------------------------------------------------------------------------------------------
section("S  Theorem R: the symmetry, the disjointness, |mu|")
ok = True
for d in range(2, 400):
    for i in range(1, d):
        if sum(dist(i * c / d) ** 2 for c in range(d)) < d / 64 - 1e-12:
            ok = False
check("S sum_c ||i c/d||^2 >= d/64, d < 400", ok)
random.seed(3)
for (b, L, i) in ((4, 3, 0), (5, 3, 3), (6, 3, 0), (7, 3, 2), (9, 2, 2)):
    N1, M, w2, w3 = classes(b, L)[i]
    w = w2 + w3
    if w % b:
        check(f"S class with b | w, b={b}", False); continue
    k = w // b
    tk = (k * (b * (b - 1) // 2)) % (b - 1)
    d = b - 1
    vecs = {}
    for n in range(N1, N1 + M):
        vecs.setdefault((n * n + n ** 3) % (b - 1), []).append(countvec(n, b))
    worst = 0.0
    for t, vs in vecs.items():
        def Fval(th):
            return sum(e(sum(th[c] * (v[c] - k) for c in range(d))) for v in vs)
        for _ in range(5):
            th = [random.random() - 0.5 for _ in range(d)]
            for J in range(b - 1):
                thJ = [th[c] + J * c / (b - 1) for c in range(d)]
                worst = max(worst, abs(Fval(thJ) - e(J * (t - tk) / (b - 1)) * Fval(th)))
    check(f"S symmetry F(theta + P_J) = e(J(t - t_k)/(b-1)) F(theta), b={b} ({M} roots, {len(vecs)} residues)",
          worst < 1e-9, f"worst={worst:.2e}")
for b in (3, 5, 16, 64):
    ok = True
    for _ in range(300):
        th = [random.random() - 0.5 for _ in range(b - 1)]
        if random.random() < 0.5:
            th = [x * 0.05 for x in th]
        mu = (1 + sum(e(x) for x in th)) / b
        if abs(mu) ** 2 > 1 - 16 * sum(x * x for x in th) / b ** 2 + 1e-12:
            ok = False
    check(f"S |mu|^2 <= 1 - 16 |theta|^2 / b^2, b={b}", ok)

# ---------------------------------------------------------------------------------------------------------
section("G  Proposition G")
random.seed(4)
check("G |sin y sin 2y| <= 4/(3 sqrt 3)", max(abs(math.sin(y) * math.sin(2 * y)) for y in
                                               [i * math.pi / 100000 for i in range(100001)]) <= 4 / (3 * math.sqrt(3)) + 1e-12)
for r in range(2, 15):
    b = 2 ** r
    vals = []
    for a in range(b):
        p = 1.0
        for i in range(r):
            p *= abs(math.sin(math.pi * a * 2 ** i / b))
        vals.append(p)
    if r <= 8:   # the product formula against the definition
        f = [(-1) ** bin(c).count("1") for c in range(b)]
        ok = all(abs(abs(sum(f[c] * e(-a * c / b) for c in range(b)) / b) - vals[a]) < 1e-9 for a in range(b))
        check(f"G product formula for the Thue-Morse digit function, b=2^{r}", ok)
    check(f"G (a) Parseval, Thue-Morse, b=2^{r}", abs(sum(v * v for v in vals) - 1) < 1e-9)
    check(f"G (b) max <= (4/(3 sqrt 3))^floor(r/2), b=2^{r}", max(vals) <= (4 / (3 * math.sqrt(3))) ** (r // 2) + 1e-12)
    check(f"G (b) sum >= 1.299^floor(r/2) and G^447 > b, b=2^{r}", sum(vals) >= 1.299 ** (r // 2) and 447 * math.log(sum(vals)) > math.log(b),
          f"sum={sum(vals):.3f}")
print("  Thue-Morse digit function: sum_a |phi_f(a/b)| = b^x with x =",
      " ".join(f"{math.log(sum(abs(math.prod(math.sin(math.pi*a*2**i/2**r) for i in range(r))) for a in range(2**r)))/math.log(2**r):.3f}"
               for r in (4, 8, 12, 14)), "(r = 4, 8, 12, 14)")
for b in (256, 1024, 4096):
    ratios = []
    for _ in range(6 if b < 4096 else 2):
        f = [e(random.random()) for _ in range(b)]
        # DFT by direct summation
        tot = 0.0; sq = 0.0
        for a in range(b):
            z = sum(f[c] * e(-a * c / b) for c in range(b)) / b
            tot += abs(z); sq += abs(z) ** 2
        ratios.append(tot / math.sqrt(b))
        check(f"G (a) Parseval, random f, b={b}", abs(sq - 1) < 1e-9)
    m = sum(ratios) / len(ratios)
    print(f"  (c) measured: random phases, b={b}: sum_a |phi_f(a/b)| / sqrt(b) = {m:.3f}  (sqrt(pi)/2 = {math.sqrt(math.pi)/2:.3f})")
    check(f"G (c) ratio in [0.85, 0.92], b={b}", 0.85 <= m <= 0.92)

# ---------------------------------------------------------------------------------------------------------
section("V  Theorem V at toy scale (measured illustration of (7.1)-(7.5), not the theorem)")
b = 4; L = 10
N1, M, w2, w3 = classes(b, L)[1]
w = w2 + w3; k = w // b
check("V class of base 4 with w = 48", w == 48 and M == 108160)
vs = {}
for n in range(N1, N1 + M):
    v = tuple(countvec(n, b))
    vs[v] = vs.get(v, 0) + 1
lgf = [math.lgamma(i + 1) for i in range(200)]
for (rho, J) in ((0.25, ()), (0.4, ()), (0.25, (0,)), (0.3, (2,))):
    cstar = b - 1
    I = [c for c in range(b) if c not in J and c != cstar]
    q = len(I)
    D2 = q / rho ** 2

    def PsiJ(u):
        if any(u[c] != 0 for c in J):
            return 0.0
        Qv = sum(u[c] ** 2 for c in I) + sum(u[c] for c in I) ** 2
        kv = 1.0
        for c in I:
            kv *= gker(u[c], rho) ** 2
        return (D2 - Qv) * kv
    lhs = sum(cnt * PsiJ([v[c] - k for c in range(b)]) for v, cnt in vs.items())
    # the model without edges: all 48 digits independent and uniform
    mod = 0.0
    for y in compositions(w, b):
        if all(abs(y[c] - k) <= 14 for c in range(b)):
            mod += math.exp(lgf[w] - sum(lgf[x] for x in y) - w * math.log(b)) * PsiJ([y[c] - k for c in range(b)])
    mod *= M
    inball = sum(cnt for v, cnt in vs.items() if all(v[c] == k for c in J) and sum((v[c] - k) ** 2 for c in range(b)) < D2)
    print(f"  rho0={rho} J={J}: sum_n Psi_J(N(n) - k) = {lhs:.2f}, model {mod:.2f}, ratio {lhs/mod:.3f};"
          f" roots with N_c = k on J and |N - k|^2 < Delta_I^2 = {D2:.1f}: {inball}")
    check(f"V positivity and agreement within a factor 2, rho0={rho} J={J}", lhs > 0 and 0.5 <= lhs / mod <= 2 and inball > 0)

# ---------------------------------------------------------------------------------------------------------
print(f"\n{NCHECK} checks, {len(FAILS)} failed, {time.time()-T0:.1f} s")
if FAILS:
    print("FAILED:", FAILS[:20])
    sys.exit(1)
print("ALL PASS")
sys.exit(0)
