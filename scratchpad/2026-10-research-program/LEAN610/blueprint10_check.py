#!/usr/bin/env python3
"""Checks behind LEAN610/BLUEPRINT-10.md (standard library only; about 15 s).

Run:  nice -n 19 timeout 300 python3 -I LEAN610/blueprint10_check.py > LEAN610/blueprint10_check_out.txt

Each section [bc §n] is cited in the blueprint.  The script exits 1 if any check fails.
"""
import cmath
import math
import random
import sys
from fractions import Fraction

FAIL = []


def check(name, ok, info=""):
    print(("  ok   " if ok else "  FAIL ") + name + (("   " + info) if info else ""))
    if not ok:
        FAIL.append(name)


def e(x):
    return cmath.exp(2j * math.pi * x)


def dist(x):
    return abs(x - round(x))


# ---------------------------------------------------------------------------------------------
# his definitions, literally (Basic.lean, Statements.lean at 7eb2feab)
# ---------------------------------------------------------------------------------------------
def digits(b, x):                      # Nat.digits b x, least significant first, [] for 0
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def length(b, x):                      # len b x
    return len(digits(b, x))


def rootBound(b, e1, e2):              # (b - 2) / (e1 + e2) + 1   (natural subtraction, division)
    return max(b - 2, 0) // (e1 + e2) + 1


def lengthRoots(b):                    # I b = lengthRoots b 2 3
    return [n for n in range(b ** rootBound(b, 2, 3)) if length(b, n ** 2) + length(b, n ** 3) == b]


def DigitSumOK(b, n):                  # n^2 + n^3 ≡ b*(b-1)/2 [MOD b-1]
    m = b - 1
    return (n ** 2 + n ** 3) % m == (b * (b - 1) // 2) % m


def lowHalfCount(b, n):                # (word b 2 3 n).countP (· < b/2)
    w = digits(b, n ** 2) + digits(b, n ** 3)
    return sum(1 for d in w if d < b // 2)


# ---------------------------------------------------------------------------------------------
# the blueprint's definitions
# ---------------------------------------------------------------------------------------------
def digit(b, i, N):
    return N // b ** i % b


def lowc(b, w, N):
    return sum(1 for i in range(w) if digit(b, i, N) < b // 2)


def edge_positions(w, D):
    return [i for i in range(w) if i < D or i >= w - D]


def lowcE(b, w, D, N):
    return sum(1 for i in edge_positions(w, D) if digit(b, i, N) < b // 2)


def iroot6_ceil(x):                    # least n with n^6 >= x
    if x <= 1:
        return x
    n = 1 << ((x.bit_length() + 5) // 6)          # n >= x^(1/6); Newton from above gives the floor root
    while True:
        m = (5 * n + x // n ** 5) // 6
        if m >= n:
            break
        n = m
    assert n ** 6 <= x < (n + 1) ** 6
    return n if n ** 6 == x else n + 1


def structure(b):
    """w2, w3, u, v, N1, N2 of D1 (BLUEPRINT §4 D1)."""
    w2 = (2 * b + 3) // 5
    w3 = b - w2
    u = max(3 * w2 - 3, 2 * w3 - 2)
    v = min(3 * w2, 2 * w3)
    N1 = iroot6_ceil(b ** u)
    N2 = iroot6_ceil(b ** v)
    return w2, w3, u, v, N1, N2


print("[bc §1] the bridge: his definitions against D1, brute force")
for b in range(4, 21):
    I = lengthRoots(b)
    w2, w3, u, v, N1, N2 = structure(b)
    if b % 5 == 1:
        check(f"b={b}: b%5=1, I_b empty", I == [])
        continue
    J = [n for n in range(b ** rootBound(b, 2, 3)) if b ** u <= n ** 6 < b ** v]
    ok = (I == J) and u + 1 <= v and I == list(range(N1, N2)) and len(I) >= 1
    ok = ok and all(length(b, n ** 2) == w2 and length(b, n ** 3) == w3 for n in I)
    ok = ok and all(lowHalfCount(b, n) == lowc(b, w2, n ** 2) + lowc(b, w3, n ** 3) for n in I)
    ok = ok and N2 <= b ** rootBound(b, 2, 3)
    if b % 2 == 0:
        A = [n for n in I if DigitSumOK(b, n)]
        ok = ok and A == [n for n in I if (n ** 2 + n ** 3) % (b - 1) == 0]
    check(f"b={b}: I_b = [N1,N2) = sixth-power set, lengths ({w2},{w3}), lowHalfCount = lowc+lowc"
          + (", DigitSumOK <-> (b-1)|n^2+n^3" if b % 2 == 0 else ""), ok, f"|I_b|={len(I)}")
# the statement at b = 8 (k = 3), to see both sides of conj10 with his definitions
b = 8
A = [n for n in lengthRoots(b) if DigitSumOK(b, n)]
good = [n for n in A if lowHalfCount(b, n) == b // 2]
print(f"  info b=8: |A_b|={len(A)}, #(lowHalfCount = b/2)={len(good)}, A_b={A}")

print("[bc §1b] D1 for 64 <= b <= 2100, b%5 != 1, and powers of two: Setup's inequalities, exact")
bs = [b for b in range(64, 400) if b % 5 != 1] + [2 ** k for k in (9, 10, 11)] + [777, 1000, 2099]
allok = True
worst = 0.0
for b in bs:
    w2, w3, u, v, N1, N2 = structure(b)
    M = N2 - N1
    ok = (u + 1 <= v and M >= 1 and N1 <= M + 1 and w2 + w3 == b and b <= 3 * w2 and b <= 3 * w3
          and (N2 - 1) ** 2 < b ** w2 and (N2 - 1) ** 3 < b ** w3
          and b ** (w2 - 1) <= N1 ** 2 and b ** (w3 - 1) <= N1 ** 3
          and b ** w2 <= b ** 2 * M ** 2 and b ** w3 <= b ** 2 * M ** 3
          and N1 ** 6 >= b ** u and (N1 - 1) ** 6 < b ** u and N2 ** 6 >= b ** v and (N2 - 1) ** 6 < b ** v
          and N2 >= 2 * N1 - 1)
    # the interval is exactly the level set: just outside it the total length differs from b
    ok = ok and length(b, (N1 - 1) ** 2) + length(b, (N1 - 1) ** 3) != b
    ok = ok and length(b, N2 ** 2) + length(b, N2 ** 3) != b
    ok = ok and length(b, N1 ** 2) == w2 and length(b, N1 ** 3) == w3
    ok = ok and length(b, (N2 - 1) ** 2) == w2 and length(b, (N2 - 1) ** 3) == w3
    ok = ok and N2 <= b ** rootBound(b, 2, 3)
    allok = allok and ok
    worst = max(worst, N1 / M)
check(f"{len(bs)} bases: u+1<=v, N1<=M+1, lengths, s2, s3, hw2, hw3, range cut", allok,
      f"max N1/M = {worst:.4f}")
allok = all((3 * ((2 * b + 3) // 5) - 2 * (b - (2 * b + 3) // 5)) in (-1, 0, 1, 2)
            for b in range(4, 100000) if b % 5 != 1)
check("3w2 - 2w3 in {-1,0,1,2} for 4 <= b < 10^5, b%5 != 1", allok)
check("2^k % 5 != 1 iff 4 does not divide k (k < 400)", all((pow(2, k, 5) != 1) == (k % 4 != 0) for k in range(1, 400)))

# ---------------------------------------------------------------------------------------------
print("[bc §2] the expansion (chi_sub10) at b = 6, w2 = 2, w3 = 4, D = 1, N1 = 1, M = 5")


def flow(b, th, a):
    return e(th) if a < b // 2 else 1.0


def phi(b, t):
    return sum(e(-a * t) for a in range(b)) / b


def philow(b, th, t):
    return sum(flow(b, th, a) * e(-a * t) for a in range(b)) / b


def mu(th):
    return (1 + e(th)) / 2


def Flow(b, w, th, h):
    out = 1.0
    for i in range(w):
        out *= philow(b, th, b ** i * h / b ** w)
    return out


def FlowM(b, w, D, th, h):
    out = 1.0
    for i in range(w):
        t = b ** i * h / b ** w
        out *= mu(th) * phi(b, t) if D <= i < w - D else philow(b, th, t)
    return out


b, w2, w3, D, N1, M = 6, 2, 4, 1, 1, 5
assert all((N1 + t) ** 2 < b ** w2 and (N1 + t) ** 3 < b ** w3 for t in range(M)) and w2 + w3 == b
random.seed(10)
for th in (0.5, random.random(), 3 / 7):
    Acong = [t for t in range(M) if ((N1 + t) ** 2 + (N1 + t) ** 3) % (b - 1) == 0]
    chi = sum(e(th * (lowc(b, w2, (N1 + t) ** 2) + lowc(b, w3, (N1 + t) ** 3))) for t in Acong)
    chiM = sum(mu(th) ** (b - 4 * D) * e(th * (lowcE(b, w2, D, (N1 + t) ** 2) + lowcE(b, w3, D, (N1 + t) ** 3)))
               for t in Acong)
    F2 = [Flow(b, w2, th, h) for h in range(b ** w2)]
    F3 = [Flow(b, w3, th, h) for h in range(b ** w3)]
    G2 = [FlowM(b, w2, D, th, h) for h in range(b ** w2)]
    G3 = [FlowM(b, w3, D, th, h) for h in range(b ** w3)]
    tot = 0
    for j in range(b - 1):
        for t in range(M):
            n = N1 + t
            cj = e(j * (n ** 2 + n ** 3) / (b - 1))
            s2 = sum(F2[h] * e(h * n ** 2 / b ** w2) for h in range(b ** w2))
            s3 = sum(F3[h] * e(h * n ** 3 / b ** w3) for h in range(b ** w3))
            m2 = sum(G2[h] * e(h * n ** 2 / b ** w2) for h in range(b ** w2))
            m3 = sum(G3[h] * e(h * n ** 3 / b ** w3) for h in range(b ** w3))
            tot += cj * (s2 * s3 - m2 * m3)          # = M * sum_h Delta(h) Z_j(h), summed over t
    rhs = tot / (b - 1)
    check(f"theta={th:.4f}: chi - chiM = (b-1)^-1 sum_j M sum_h Delta Z_j", abs(chi - chiM - rhs) < 1e-9,
          f"|A|={len(Acong)}, |lhs|={abs(chi - chiM):.6f}, diff={abs(chi - chiM - rhs):.2e}")

# ---------------------------------------------------------------------------------------------
print("[bc §3] the local factor (D4)")
random.seed(3)
worst_eq = worst_diff = 0.0
ok_dom = ok_lip = True
for b in (4, 6, 20, 22, 64, 128):
    for _ in range(200):
        th, t = random.random(), random.uniform(-2, 2)
        hb = b // 2
        lhs = philow(b, th, t)
        worst_eq = max(worst_eq, abs(lhs - phi(hb, t) * (e(th) + e(-hb * t)) / 2))
        d = lhs - mu(th) * phi(b, t)
        worst_diff = max(worst_diff, abs(d - phi(hb, t) * (e(th) - 1) * (1 - e(-hb * t)) / 4))
        ok_dom = ok_dom and abs(lhs) <= abs(phi(hb, t)) + 1e-12 and abs(mu(th) * phi(b, t)) <= abs(phi(hb, t)) + 1e-12
        ok_lip = ok_lip and abs(d) <= math.pi * b * abs(t) + 1e-12
check("philow = phi_(b/2) (e(theta) + e(-(b/2)t))/2", worst_eq < 1e-12, f"max err {worst_eq:.1e}")
check("philow - mu phi_b = phi_(b/2) (e(theta)-1)(1-e(-(b/2)t))/4", worst_diff < 1e-12, f"max err {worst_diff:.1e}")
check("|philow| <= |phi_(b/2)| and |mu phi_b| <= |phi_(b/2)|", ok_dom)
check("|philow - mu phi_b| <= pi b |t|", ok_lip)


def gam(m):
    return 1.0 if m <= 1 else 1 / (2 * (m - 1))


def env0(b, a):                        # env b 0 a of DigitSumCore (c = 0)
    j = (a + b - 0) % b
    return gam(min(j, b - j))


ok_env = True
ok_sum = True
for b in (4, 6, 8, 20, 64, 256, 1024):
    for a in range(b):
        for s in range(40):
            t = (a + (s + 0.5) / 40) / b + random.randint(-3, 3)
            ok_env = ok_env and abs(phi(b // 2, t)) <= env0(b // 2, a // 2) + 1e-12
    ok_sum = ok_sum and sum(env0(b // 2, a // 2) for a in range(b)) <= 2 * (math.log(b) + 4)
check("t in the base-b cell a  =>  |phi_(b/2)(t)| <= env (b/2) 0 (a/2) = g10 b a", ok_env)
check("sum_a g10 b a <= 2 (log b + 4)", ok_sum)
worst_rho = 0.0
for b in list(range(20, 80, 2)) + [128, 512, 4096]:
    lo = 1 / (b + 1) - 1 / b ** 3
    assert lo >= 1 / (3 * (b // 2))
    for s in range(4001):
        t = lo + (0.5 - lo) * s / 4000
        worst_rho = max(worst_rho, abs(phi(b // 2, t)))
check("dist(t) >= 1/(b+1) - 1/b^3  =>  |phi_(b/2)(t)| <= 24/25 (and 1/(b+1)-1/b^3 >= 1/(3(b/2)))",
      worst_rho <= 0.96, f"sup = {worst_rho:.5f}")
check("1/(b+1) - 1/b^3 >= 2/(3b) for 4 <= b <= 20000 (false at b = 3)",
      all(Fraction(1, b + 1) - Fraction(1, b ** 3) >= Fraction(2, 3 * b) for b in range(4, 20001))
      and not Fraction(1, 4) - Fraction(1, 27) >= Fraction(2, 9))

# ---------------------------------------------------------------------------------------------
print("[bc §4] the two-coefficient inverse theorem (D3): exponents and the two auxiliary lemmas")
a3, e3, c3, f3 = 31, 10, 74, 26        # WeylTop.expo 3
a2, e2, c2, f2 = 6, 2, 16, 6           # WeylTop.expo 2
check("1 + 6 pi 2^74 <= 2^79", 1 + 6 * math.pi * 2 ** 74 <= 2 ** 79)
# X = 1/delta.  Step B: partial sum >= M/(2^79 X^27);  Step C: /Q3 -> M/(2^(79+a3) X^(27+e3))
pB, xB = 79, f3 + 1
pC, xC = pB + a3, xB + e3
aQ2, eQ2 = a2 + e2 * pC, e2 * xC                    # Q2 <= 2^a2 (M/Pi)^e2
cQ2, fQ2 = c2 + f2 * pC, f2 * xC                    # ||Q2 g2|| <= 2^c2 (M/Pi)^f2 M^-2  (U^(f2-2) <= M^(f2-2))
a, ee_, = aQ2 + a3, eQ2 + e3
cg2, fg2 = cQ2 + a3, fQ2 + e3                       # ||Q g2|| <= Q3 ||Q2 g2||
cg3, fg3 = aQ2 + c3, eQ2 + f3                       # ||Q g3|| <= Q2 ||Q3 g3||
print(f"  info: partial sum >= M/(2^{pB} X^{xB}); twisted quadratic sum >= M/(2^{pC} X^{xC});"
      f" Q2 <= 2^{aQ2} X^{eQ2}; ||Q2 g2|| <= 2^{cQ2} X^{fQ2} M^-2")
check("InvTwo 257 84 707 232", (a, ee_) == (257, 84) and (max(cg2, cg3), max(fg2, fg3)) == (707, 232)
      and f2 >= 2, f"Q <= 2^{a} X^{ee_}; ||Q g2|| <= 2^{cg2} X^{fg2} M^-2; ||Q g3|| <= 2^{cg3} X^{fg3} M^-3")
# periodic_fourier
random.seed(5)
okp = True
for Q in (1, 2, 5, 12):
    f = [e(random.random()) for _ in range(Q)]
    c = [sum(f[v] * e(-l * v / Q) for v in range(Q)) / Q for l in range(Q)]
    okp = okp and all(abs(cl) <= 1 + 1e-12 for cl in c)
    okp = okp and all(abs(f[m % Q] - sum(c[l] * e(l * m / Q) for l in range(Q))) < 1e-9 for m in range(3 * Q + 2))
check("periodic_fourier: f(m) = sum_l c_l e(l m/Q), |c_l| <= 1", okp)
# the cubic phase is periodic: a m^3 / Q depends on m mod Q modulo 1
check("e(a m^3/Q) is Q-periodic", all((a_ * m ** 3 - a_ * (m % Q) ** 3) % Q == 0
                                       for Q in range(1, 30) for a_ in (-7, 3, 10) for m in range(100)))
# abel_bound
okab = True
for _ in range(200):
    n = random.randint(1, 30)
    x = [e(random.random()) * random.random() for _ in range(n)]
    y = [e(0.01 * random.random() * u) * random.random() for u in range(n)]
    X = max(abs(sum(x[:U])) for U in range(n + 1))
    V = sum(abs(y[u + 1] - y[u]) for u in range(n - 1))
    okab = okab and abs(sum(y[u] * x[u] for u in range(n))) <= X * (1 + V) + 1e-9
check("abel_bound on 200 random instances", okab)
# the smooth factor: |e(g(m+1)) - e(g(m))| <= 2 pi |nu|/Q ((m+1)^3 - m^3) <= 6 pi |nu| M^2 for m+1 < M
check("(m+1)^3 - m^3 <= 3 M^2 for m + 1 <= M", all((m + 1) ** 3 - m ** 3 <= 3 * M ** 2
                                                    for M in range(1, 200) for m in range(M)))
# a small end-to-end sanity test of the statement's shape at d = 3 (not of its constants)
okW = True
for _ in range(20):
    Q0 = random.randint(1, 4)
    g3_, g2_ = Fraction(random.randint(0, Q0), Q0), Fraction(random.randint(0, Q0), Q0)
    Mm = 240
    S = abs(sum(e(float(g3_) * m ** 3 + float(g2_) * m ** 2) for m in range(Mm)))
    if S >= Mm / 16:        # then Q = Q0 has ||Q g|| = 0
        okW = okW and dist(Q0 * float(g3_)) < 1e-9 and dist(Q0 * float(g2_)) < 1e-9
check("sanity: rational coefficients with denominator Q0 are caught by Q = Q0", okW)

# ---------------------------------------------------------------------------------------------
print("[bc §5] transfer (D2): the algebra")
random.seed(8)
okt = True
for _ in range(100):
    N1 = random.randint(0, 50)
    b2, b3 = random.random(), random.random()
    g = [b2 * N1 ** 2 + b3 * N1 ** 3, 2 * b2 * N1 + 3 * b3 * N1 ** 2, b2 + 3 * b3 * N1, b3]
    for t in range(5):
        n = N1 + t
        okt = okt and abs(b2 * n ** 2 + b3 * n ** 3 - sum(g[i] * t ** i for i in range(4))) < 1e-6 * (1 + n ** 3)
check("beta2 n^2 + beta3 n^3 = sum_i gamma_i t^i with gamma_3 = beta3, gamma_2 = beta2 + 3 N1 beta3", okt)
check("1 + 3 N1/M <= 7 <= 2^3 - 1 when N1 <= M + 1, M >= 1",
      all(Fraction(M_ + 3 * N1_, M_) <= 7 for M_ in range(1, 60) for N1_ in range(M_ + 2)))
# character identity for the congruence
check("(1/q) sum_j e(j X/q) = [q | X]",
      all(abs(sum(e(j * X / q) for j in range(q)) / q - (1 if X % q == 0 else 0)) < 1e-9
          for q in range(1, 12) for X in range(40)))

# ---------------------------------------------------------------------------------------------
print("[bc §6] the constants (BLUEPRINT §5), exact integers at k = k0 and beyond")
A_, E_, C_, F_ = 257, 84, 707, 232     # InvTwo
CV = C_ + 2                            # the exponent in VT
K1, K2, DD = 506, 1395, 1500
g = 2 * (2 * E_ + F_)                  # 1600/... : G^(4(2e+f)) <= b is asked, 4(2e+f) = 1600
check("4 (2e + f) = 1600 and 2a + (c+2) + 4 = 1227", 4 * (2 * E_ + F_) == 1600 and 2 * A_ + CV + 4 == 1227)


def clog2(x):
    return (x - 1).bit_length()


k0 = 2 * 1600 * (2 * clog2(1600) + 3)
check("threshold_nat with g = 1600: k0 = 2g(2 clog2 g + 3) = 80000", k0 == 80000 and clog2(1600) == 11)


def params_ok(k, jmax=400):
    """b = 2^k.  All of §5 in exact integer arithmetic on exponents of 2 (b, T, Q, V are powers of 2)."""
    G = 2 * k + 10                                     # G10 b = 2 (log2 b + 5), an integer here
    ok = True
    ok = ok and (k + 5) ** 2 >= G                      # G <= (k+5)^2
    ok = ok and (k + 5) ** 3200 <= 2 ** k              # threshold_nat, n = k, g = 1600
    ok = ok and G ** 1600 <= 2 ** k                    # hk of G_pow_le (k = 4)
    ok = ok and 1227 <= k                              # hab of G_pow_le
    ok = ok and 2 * (math.log(2 ** k) + 4) <= G        # hG  (2(log b + 4) <= G)
    # hQ, hV with T0 = b^6
    eQ0 = A_ + k + E_ * 6 * k                          # log2 QT b a e 1 T0
    eV0 = CV + 1 + 2 * k + F_ * 6 * k                  # log2 VT b (c+2) f 2 T0
    ok = ok and eQ0 <= K1 * k and eV0 <= K2 * k

    def pT(j):                                         # clog_b (2 Q^2), T = b^6 4^j
        eQ = A_ + k + E_ * (6 * k + 2 * j)
        return -(-(1 + 2 * eQ) // k)

    def sT(j):                                         # clog_b (2 V + 1)
        eV = CV + 1 + 2 * k + F_ * (6 * k + 2 * j)
        return -(-(eV + 2) // k)                       # 2V+1 in (2^(eV+1), 2^(eV+2))

    ok = ok and pT(0) <= DD and sT(0) <= DD and K2 + 2 <= DD and K1 <= DD
    ok = ok and pT(0) <= 2 * K1 + 1 and sT(0) <= K2 + 1
    # hsmall: term_j = 8 G^(2(p+s)) / T_j <= 16 G^14 / (b^3 2^j), T_j = b^6 4^j, levels j+1
    lg = math.log2(G)
    for j in range(jmax):
        p, s = pT(j + 1), sT(j + 1)
        # (G^(p+s-7))^4 <= T_(j+1)  (G_pow_le)
        ok = ok and 4 * max(p + s - 7, 0) * lg <= 6 * k + 2 * (j + 1)
        lhs = 3 + 2 * (p + s) * lg - (6 * k + 2 * j)
        rhs = 4 + 14 * lg - 3 * k - j
        ok = ok and lhs <= rhs
    # Esmall = 32 G^14 / b^3 <= 1/(2 b^2)
    ok = ok and 6 + 14 * lg <= k
    # Ebig: 4 G^(2(p0+s0)) (eta2 + eta3) with w <= b, nb >= 136 k
    w_min = -(-2 ** k // 3)                            # b <= 3 w
    nb = (w_min - 2 * DD) // (K1 + 2)
    ok = ok and nb >= 136 * k and 2 * DD <= w_min
    log2_eta = 1 + max(math.log2(math.pi) + k + K2 * k - DD * k, 1 + 136 * k * math.log2(24 / 25))
    ok = ok and 17 * 8 * k <= nb and math.log2(24 / 25) * 17 <= -1
    log2_Ebig = 2 + 2 * (pT(0) + sT(0)) * lg + 1 + log2_eta
    ok = ok and log2_Ebig <= -2 * k - 1
    ok = ok and 2 * (2 * DD) ** 2 <= 2 ** (k - 1) - 2 * DD and 4 * DD <= 2 ** (k - 1)   # binomial window
    return ok, (pT(0), sT(0), log2_Ebig / k)


for k in (80000, 80001, 80002, 80003, 100003, 10 ** 6 + 1):
    ok, info = params_ok(k, jmax=400 if k < 200000 else 50)
    check(f"k = {k}: threshold, hQ, hV, hp, hs, hsmall terms, Esmall, Ebig, binomial window", ok,
          f"pT0={info[0]}, sT0={info[1]}, log_b Ebig = {info[2]:.3f}")
# the largest k at which the threshold inequality (k+5)^3200 <= 2^k fails (for the notes)
kk = 80000
while kk > 1 and (kk + 5) ** 3200 <= 2 ** kk:
    kk -= 1000
print(f"  info: (k+5)^3200 <= 2^k still holds at k = {kk + 1000}, fails at k = {kk}")
kk = 60000
while (2 * kk + 10) ** 1600 > 2 ** kk:
    kk += 1
print(f"  info: least k >= 60000 with (2k+10)^1600 <= 2^k: k = {kk}")
check("(24/25)^17 <= 1/2", Fraction(24, 25) ** 17 <= Fraction(1, 2))
check("2^k >= 3 (508 (136 k + 1) + 3000) for k >= 30 (checked to 5000)",
      all(2 ** k >= 3 * (508 * (136 * k + 1) + 3000) for k in range(30, 5000)))

# ---------------------------------------------------------------------------------------------
print("[bc §7] the binomial lemmas (D8), exact")
check("central_sq: 16^m <= C(2m,m)^2 4m, 1 <= m <= 1500",
      all(16 ** m <= math.comb(2 * m, m) ** 2 * 4 * m for m in range(1, 1501)))
check("the step of central_sq: (2m+1)^2 >= 4m(m+1)", all((2 * m + 1) ** 2 >= 4 * m * (m + 1) for m in range(5000)))
check("choose_ratio: C(2m,m)(m - y^2) <= C(2m,m+y) m, y^2 <= m <= 400",
      all(math.comb(2 * m, m) * (m - y * y) <= math.comb(2 * m, m + y) * m
          for m in range(1, 401) for y in range(0, math.isqrt(m) + 1)))
check("the step of choose_ratio: (m-y^2)(m-y) - (m-(y+1)^2)(m+y+1) = y^3 + (y+1)^3",
      all((m - y * y) * (m - y) - (m - (y + 1) ** 2) * (m + y + 1) == y ** 3 + (y + 1) ** 3
          for m in range(60) for y in range(60)))
okc = True
for m in range(1, 301):
    d = math.isqrt(m // 2)
    for x in range(max(m - d, 0), m + d + 1):
        okc = okc and (4 ** m) ** 2 <= (math.comb(2 * m, x) * 4) ** 2 * m       # 4^m/(4 sqrt m) <= C(2m,x)
check("choose_near_central: 4^m/(4 sqrt m) <= C(2m,x), |x-m| <= d, 2d^2 <= m <= 300", okc)

# ---------------------------------------------------------------------------------------------
print("[bc §8] the last step and the abstract shell lemma (D6)")
check("1/(4 sqrt b) - 2/b >= 1/(8 sqrt b) for b >= 256",
      all(1 / (4 * math.sqrt(b)) - 2 / b >= 1 / (8 * math.sqrt(b)) - 1e-15 for b in range(256, 20000)))
random.seed(11)
oks = True
for _ in range(300):
    n = random.randint(1, 40)
    T = [random.randint(1, 5)]
    for _j in range(60):
        T.append(T[-1] + random.randint(1, 9))
    z = [random.random() * random.choice((1, 0.1, 0.01, 0)) for _ in range(n)]
    Dl = [random.random() for _ in range(n)]
    Lv = [sum(Dl[h] for h in range(n) if 1 / T[j + 1] <= z[h]) for j in range(60)]
    lhs = sum(Dl[h] * z[h] for h in range(n) if z[h] < 1 / T[0])
    # frequencies with z below every level contribute < Dl/T_J each; the lemma takes J large enough
    Jbig = 60
    small = [h for h in range(n) if 0 < z[h] < 1 / T[Jbig]]
    if small:
        continue
    oks = oks and lhs <= sum(Lv[j] / T[j] for j in range(Jbig)) + 1e-12
check("shells_abs on random instances", oks)

# ---------------------------------------------------------------------------------------------
print("[bc §9] inversion without an integral (D7) at b = 6, w2 = 2, w3 = 4, D = 1, N1 = 1, M = 5")
b, w2, w3, D, N1, M = 6, 2, 4, 1, 1, 5
Np = b - 4 * D
Acong = [t for t in range(M) if ((N1 + t) ** 2 + (N1 + t) ** 3) % (b - 1) == 0]
Sc = {t: lowc(b, w2, (N1 + t) ** 2) + lowc(b, w3, (N1 + t) ** 3) for t in Acong}
Se = {t: lowcE(b, w2, D, (N1 + t) ** 2) + lowcE(b, w3, D, (N1 + t) ** 3) for t in Acong}
cv = [sum(1 for t in Acong if Sc[t] == v) for v in range(b + 1)]
qv = [sum(math.comb(Np, v - Se[t]) / 2 ** Np for t in Acong if Se[t] <= v) for v in range(b + 1)]
check("0 <= Scnt <= b and 0 <= Sedge <= 4D on A", all(0 <= Sc[t] <= b and 0 <= Se[t] <= 4 * D for t in Acong))
okc = okq = True
random.seed(12)
for th in [random.random() for _ in range(5)] + [k / (b + 1) for k in range(b + 1)]:
    chi = sum(e(th * Sc[t]) for t in Acong)
    chiM = sum(mu(th) ** Np * e(th * Se[t]) for t in Acong)
    okc = okc and abs(chi - sum(cv[v] * e(th * v) for v in range(b + 1))) < 1e-9
    okq = okq and abs(chiM - sum(qv[v] * e(th * v) for v in range(b + 1))) < 1e-9
check("chi10(theta) = sum_{v<=b} c_v e(theta v)", okc)
check("chiM10(theta) = sum_{v<=b} qmod10(v) e(theta v)   (binomial theorem for mu^N')", okq)
n = b + 1
okx = True
for s_ in range(b + 1):
    ext = sum((sum(e(k / n * Sc[t]) for t in Acong) - sum(mu(k / n) ** Np * e(k / n * Se[t]) for t in Acong))
              * e(-k * s_ / n) for k in range(n)) / n
    okx = okx and abs(ext - (cv[s_] - qv[s_])) < 1e-9
check("coefficient extraction on Z/(b+1): c_s - q(s) = (1/n) sum_k (chi - chiM)(k/n) e(-ks/n)", okx,
      f"sum q = {sum(qv):.6f} = |A| = {len(Acong)}")

# ---------------------------------------------------------------------------------------------
print("[bc §10] dyadic / non-dyadic through BSmooth at J = 0 (D5), b = 2^k")
okd = okn = True
for (k_, K) in ((1, 1), (1, 3), (2, 1), (2, 2), (3, 1), (3, 2), (4, 1)):
    b = 2 ** k_
    for q in range(1, b ** K + 1):
        dyadic = (q & (q - 1)) == 0
        for a_ in range(1, q + 1):
            if math.gcd(a_, q) != 1:
                continue
            r = Fraction(a_, q)
            if dyadic:      # stabIndex_two_pow: b^i r is an integer for i >= K
                okd = okd and all((b ** i * r).denominator == 1 for i in range(K, K + 3))
            else:           # not_smooth_recur: in K + 2 consecutive i one has dist >= 1/(b+1)
                for i0 in range(0, 6):
                    ds = [abs(b ** i * r - round(b ** i * r)) for i in range(i0, i0 + K + 2)]
                    okn = okn and max(ds) >= Fraction(1, b + 1)
check("den | (2^k)^i and den <= b^K  =>  b^i r integer for i >= K", okd)
check("den not a power of 2, den <= b^K  =>  every K+2 consecutive i contain one with ||b^i r|| >= 1/(b+1)", okn)

print()
if FAIL:
    print("FAILED:", FAIL)
    sys.exit(1)
print("all checks passed")
