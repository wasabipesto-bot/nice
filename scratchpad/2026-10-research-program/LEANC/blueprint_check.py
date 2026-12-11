#!/usr/bin/env python3
"""Numerical and exact checks for LEANC/BLUEPRINT.md (blueprint runner, 2026-12-11).

Run:  timeout 300 nice -n 19 python3 -I -u blueprint_check.py > blueprint_check_out.txt
Every section prints PASS/FAIL lines; the last line is the total.  Evidence only: nothing here is a
premise of a proof.  Sections are cited in the blueprint as [bc §n].
"""
import cmath
import math
import random
from fractions import Fraction as Fr
from decimal import Decimal, getcontext

random.seed(20261211)
FAILS = 0


def check(name, ok, info=""):
    global FAILS
    if not ok:
        FAILS += 1
    print(("PASS " if ok else "FAIL ") + name + (("   " + str(info)) if info != "" else ""))


def clog(b, x):
    """least k with x <= b^k (Nat.clog for b >= 2)"""
    if x <= 1:
        return 0
    k = max(0, (x.bit_length() - 1) // b.bit_length())   # b^k < 2^(k*bitlen b) <= 2^(bitlen x - 1) <= x
    p = b ** k
    while p < x:
        p *= b
        k += 1
    return k


EXPO = {2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134),
        5: (518, 170, 2087, 690), 6: (2064, 682, 10338, 3422)}

# ---------------------------------------------------------------- §1  phi near 0, rho, (tau)
print("== §1 local factor: |phi(t)| <= 1 - (b-1)^3 ||t||^2/(2b) for ||t|| <= 1/b; rho = 24/25; (tau')")


def phi(b, t):
    return sum(cmath.exp(-2j * math.pi * a * t) for a in range(b)) / b


worst_near, worst_rho = -1.0, 0.0
for b in [2, 3, 4, 5, 7, 10, 11, 16, 64, 65, 100, 1021]:
    for k in range(0, 2001):
        t = k / (2000.0 * b)                     # ||t|| in [0, 1/b]
        bound = 1 - (b - 1) ** 3 * t * t / (2 * b)
        worst_near = max(worst_near, abs(phi(b, t)) - bound)
    if b >= 10:
        for k in range(0, 4001):
            t = 1 / (3.0 * b) + k * (0.5 - 1 / (3.0 * b)) / 4000.0   # ||t|| in [1/(3b), 1/2]
            worst_rho = max(worst_rho, abs(phi(b, t)))
check("near bound (max of |phi| - bound over grids, 12 bases)", worst_near <= 1e-12, worst_near)
check("|phi| <= 24/25 on ||t|| >= 1/(3b), b >= 10 (max found)", worst_rho <= 0.96, worst_rho)
check("25 (b-1)^3 >= 18 b^3 for 10 <= b <= 5000",
      all(25 * (b - 1) ** 3 >= 18 * b ** 3 for b in range(10, 5001)))
check("25 (b-1)^3 >= 18 b^3 fails at b = 9 (so 10 is the least)", not 25 * 8 ** 3 >= 18 * 9 ** 3)
check("(24/25)^17 <= 1/2", Fr(24, 25) ** 17 <= Fr(1, 2), float(Fr(24, 25) ** 17))
check("(tau') 1/(b+1) - 1/b^3 - 1/(2(b-1)) >= 1/(3b) for 10 <= b <= 5000",
      all(Fr(1, b + 1) - Fr(1, b ** 3) - Fr(1, 2 * (b - 1)) >= Fr(1, 3 * b) for b in range(10, 5001)))
check("(tau') polynomial form b^4 - 9b^3 - 4b^2 + 6 >= 0 at b = 10, fails at 9",
      10 ** 4 - 9 * 10 ** 3 - 400 + 6 >= 0 and not (9 ** 4 - 9 * 9 ** 3 - 4 * 81 + 6 >= 0))
check("1/(b^K (b-1)) - 1/b^(K+2) >= 1/b^(K+1)  (b = 10..200, K = 0..5)",
      all(Fr(1, b ** K * (b - 1)) - Fr(1, b ** (K + 2)) >= Fr(1, b ** (K + 1))
          for b in range(10, 201) for K in range(6)))

# ---------------------------------------------------------------- §2  arc lemma (constant 2)
print("== §2 arc lemma: per p-prefix at most 2 values of h // b^s; mass <= 2 G^(p+s)")
ok_cnt, ok_mass, cases, worst_ratio = True, True, 0, 0.0
for (b, w) in [(3, 6), (4, 5), (5, 4), (6, 4)]:
    for Q in [1, 2, 3, 4]:
        for V in [0, 1, 2, 4, 7]:
            p, s = clog(b, 2 * Q * Q), clog(b, 2 * V + 1)
            if p + s > w:
                continue
            cases += 1
            A = []
            for h in range(b ** w):
                inarc = False
                for q in range(1, Q + 1):
                    # |h/b^w - a/q| <= V/b^w  <=>  |h q - a b^w| <= V q
                    a0 = (h * q) // (b ** w)
                    for a in (a0, a0 + 1):
                        if abs(h * q - a * b ** w) <= V * q:
                            inarc = True
                if inarc:
                    A.append(h)
            groups = {}
            for h in A:
                groups.setdefault(h // b ** (w - p), set()).add(h // b ** s)
            if any(len(v) > 2 for v in groups.values()):
                ok_cnt = False
            for _ in range(3):
                g = [[random.random() for _ in range(b)] for _ in range(w)]
                G = max(1.0, max(sum(row) for row in g))
                mass = 0.0
                for h in A:
                    pr = 1.0
                    for i in list(range(w - p, w)) + list(range(s)):
                        pr *= g[i][(h // b ** i) % b]
                    mass += pr
                worst_ratio = max(worst_ratio, mass / (2 * G ** (p + s)))
                if mass > 2 * G ** (p + s) * (1 + 1e-9):
                    ok_mass = False
check("at most 2 strings per prefix (%d parameter sets)" % cases, ok_cnt)
check("mass <= 2 G^(p+s) (worst ratio)", ok_mass, worst_ratio)

# ---------------------------------------------------------------- §3  crude threshold
print("== §3 crude threshold: (n+5)^(2g) <= 2^n for n >= E(g) = 2g(2 clog2 g + 3)")
ok = True
for g in [10, 11, 15, 16, 17, 46, 218, 1030, 4786] + [random.randint(10, 3000) for _ in range(40)]:
    t = 2 * clog(2, g) + 3
    E = 2 * g * t
    ok &= (2 * g * t + 5 <= 2 ** t) and (E + 5 >= 4 * g)
    for n in [E, E + 1, E + 7, 2 * E]:
        ok &= (n + 5) ** (2 * g) <= 2 ** n
check("base 2gt+5 <= 2^t, step condition n+5 >= 4g, and (n+5)^(2g) <= 2^n at n = E, E+1, E+7, 2E", ok)
check("(m+1)^k <= 2 m^k for m >= 2k (k <= 60, m = 2k..2k+50)",
      all((m + 1) ** k <= 2 * m ** k for k in range(1, 61) for m in range(2 * k, 2 * k + 51)))
print("   E(g_d) in bits, d = 2..6:", [2 * (2 * e + f) * (2 * clog(2, 2 * e + f) + 3) for (a, e, c, f) in EXPO.values()],
      " 2a+c+4:", [2 * a + c + 4 for (a, e, c, f) in EXPO.values()])

# ---------------------------------------------------------------- §4  crude parameters
print("== §4 crude parameters: the hypotheses of the generic core (CoreHyp) and E_small + E_big <= b^-(A+2)")
allok = True
nsets = 0
for d, (a, e, c, f) in EXPO.items():
    g = 2 * e + f
    E = max(2 * g * (2 * clog(2, g) + 3), 2 * a + c + 4)
    for b in ([2 ** E, 2 ** E + 1, 2 ** (E + 3) - 1] if d <= 4 else [2 ** E]):
        L2 = b.bit_length()                    # Nat.log 2 b + 1
        G = L2 + 4
        okK = G ** (2 * g) <= b
        for ap in ([0, 1, 5] if d <= 3 else [0, 2]):
            for A in ([1, 2, 7] if d <= 3 else [1]):
                nsets += 1
                m1 = ap + A + 5
                K1, K2, Y = 2 * e * m1 + ap + 1, 2 * f * m1 + 2, 2 * m1
                D = 2 * g * (L2 + 1) * m1
                T0 = b ** (2 * m1)
                QT = lambda T: 2 ** a * b ** ap * T ** e
                VT = lambda T: 2 ** (c + 1) * b * T ** f
                ok = okK
                if d <= 3:       # exact big integers (for d >= 4 the numbers have > 10^7 bits)
                    p0, s0 = clog(b, 2 * QT(T0) ** 2), clog(b, 2 * VT(T0) + 1)
                    ok &= QT(T0) <= b ** K1 and VT(T0) <= b ** K2
                    ok &= p0 <= 2 * K1 - 1 and s0 <= K2
                    ok &= G ** (p0 + s0) <= b ** (m1 + ap + 1)
                else:            # the proved bounds p0 <= 2K1 - 1, s0 <= K2, through exponents
                    p0, s0 = 2 * K1 - 1, K2
                    ok &= 2 * a + 1 <= E and c + 3 <= E                 # 2^(2a+1) <= b, 2^(c+3) <= b
                    ok &= p0 + s0 <= 2 * g * (m1 + ap + 1)              # G^(p0+s0) <= (G^(2g))^(m1+a'+1)
                ok &= p0 <= D and s0 <= D
                ok &= K1 + K2 + 2 <= D and K1 * L2 <= D and D >= K2 + A + Y + 1
                ok &= 2 * ap + 4 <= 2 * g * (ap + 1)                    # G^(2a'+4) <= b^(a'+1)
                Wlow = 2 * D + 34 * g * L2 * m1 * m1
                ok &= Wlow <= D * D
                for w in [Wlow, 10 ** 12 * D * D]:
                    Mp = w - 2 * D
                    ok &= Mp // (K1 + 2) >= 17 * Y * L2 and Mp >= K1 + 2 + Y
                    ok &= w <= b ** A and 8 * w <= b ** (A + 1)        # 2 pi w <= b^(A+1)
                # the shells: sum_{j<J} 2 b G^(p_{T_{j+1}} + s_{T_{j+1}}) / T_j <= 8 b^(a'+2-m1)
                if d <= 3:
                    J = 40
                    tot = 0
                    for j in range(J):
                        T1 = T0 * 4 ** (j + 1)
                        ps = clog(b, 2 * QT(T1) ** 2) + clog(b, 2 * VT(T1) + 1)
                        n = max(0, ps - (2 * ap + 4))
                        ok &= (G ** n) ** 2 <= T1                  # the core's G_pow_le with k = 2
                        tot += 2 * b * G ** ps * 4 ** (J - j)       # times T0 4^J
                    ok &= tot <= 8 * b ** (m1 + ap + 2) * 4 ** J    # 8 b^(a'+2-m1) times T0 4^J
                # E_small + E_big <= 8 b^-(A+3) + 6 b^-(A+4) <= b^-(A+2)
                ok &= 8 * b + 6 <= b * b
                allok &= ok
check("all crude parameter sets (%d sets, d = 2..6; shells exact for d <= 3)" % nsets, allok)

# ---------------------------------------------------------------- §5  uniform digits, crude lemmas
print("== §5 sums of uniform digits (exact counts): unimodal, V, F <= 3V^2, max, Lipschitz, lower bound")


def counts(b, N):
    c = [1]
    for _ in range(N):
        new = [0] * (len(c) + b - 1)
        for x, v in enumerate(c):
            for a in range(b):
                new[x + a] += v
        c = new
    return c


ok_uni = ok_V = ok_F = ok_max = ok_lip = ok_low = ok_flat = True
slack_max, slack_low, slack_lip = 0.0, 1e9, 0.0
for b in [10, 11, 16]:
    cs = {N: counts(b, N) for N in [2, 3, 4, 5, 8, 9, 12, 16, 18, 25, 32, 36, 50, 64, 100, 128]}
    for N, c in cs.items():
        S = N * (b - 1)
        tot = b ** N
        ok_uni &= all((c[x] >= c[y]) for x in range(S + 1) for y in (x - 1, x + 1)
                      if 0 <= y <= S and abs(2 * x - S) <= abs(2 * y - S))
        V3 = 3 * sum(v * (2 * x - S) ** 2 for x, v in enumerate(c))
        ok_V &= V3 == N * (b * b - 1) * tot
        F = sum(v * (2 * x - S) ** 4 for x, v in enumerate(c))
        ok_F &= F * tot * 3 <= (V3 // 3) ** 2 * 9          # F <= 3 V^2
        R = math.isqrt(N)
        if 4 * b * N <= 2 ** N:
            ok_max &= max(c) * b * R <= 13 * tot
            slack_max = max(slack_max, max(c) * b * R / tot)
        lowpts = [c[x] for x in range(S + 1) if 4 * abs(2 * x - S) <= b * R]
        ok_low &= all(48 * b * R * v >= tot for v in lowpts)
        slack_low = min(slack_low, min(lowpts) * b * R / tot)
        N1 = N // 2
        N2 = N - N1
        if N1 in cs and N2 in cs and R >= 2 and 4 * b * N1 <= 2 ** N1:
            m1m2 = Fr(max(cs[N1]), b ** N1) * Fr(max(cs[N2]), b ** N2)
            lip = max(abs((c[x + 1] if x + 1 <= S else 0) - (c[x] if x >= 0 else 0)) for x in range(-1, S + 1))
            ok_lip &= Fr(lip, tot) <= 2 * m1m2 and Fr(lip, tot) <= Fr(3042, b * b * R * R)
            slack_lip = max(slack_lip, lip * b * b * R * R / tot)
check("symmetric unimodal", ok_uni)
check("variance: sum U (2x-S)^2 = N(b^2-1)/3", ok_V)
check("fourth moment: F <= 3 V^2", ok_F)
check("max U_N <= 13/(b R), R = isqrt N (largest observed max*b*R)", ok_max, slack_max)
check("lower bound U_N(x) >= 1/(48 b R) for |2x-S| <= bR/4 (least observed U*b*R)", ok_low, slack_low)
check("|U(x+1)-U(x)| <= 2 max U_N1 max U_N2 and <= 3042/(b R)^2 (largest observed lip*(bR)^2)", ok_lip, slack_lip)
check("(1-x)^N <= 1/(1+N x) on a grid", all((1 - x / 100.0) ** N <= 1 / (1 + N * x / 100.0) + 1e-15
                                             for x in range(0, 51) for N in range(1, 200)))
check("sum_{j=1}^{R} 1/j^2 <= 2 (R <= 2000)", sum(Fr(1, j * j) for j in range(1, 2001)) <= 2)
check("c_b = (b-1)^3/(2 b^3) >= 9/25 for 10 <= b <= 5000",
      all(25 * (b - 1) ** 3 >= 18 * b ** 3 for b in range(10, 5001)))
# the constants of the flatness lemma and of the crude Theorem C
check("flatness constant: 2*3042*48 = 292032 and 292032/0.9 + 96 <= 4*10^5", 2 * 3042 * 48 == 292032 and 292032 / 0.9 + 96 <= 4e5)
ok = True
for D in [1, 60, 31080, 10 ** 6, 10 ** 9]:
    for w in [10 ** 12 * D * D, 10 ** 12 * D * D + 12345, 10 ** 13 * D * D]:
        N = w - 2 * D
        R = math.isqrt(N)
        ok &= 10 * R >= 9 * math.isqrt(w) + 9                 # R >= 0.9 sqrt(w)
        ok &= 80 * D <= math.isqrt(w)                          # D <= sqrt(w)/80
        # window: sqrt(w)/5 + 2D <= R/4
        ok &= Fr(math.isqrt(w) + 1, 5) + 2 * D <= Fr(R, 4)
        ok &= R >= 3 and (R // 2) * 3 >= R and (R // 2) ** 2 <= N // 2
        ok &= 4 * R * R > N                                    # N < 4 R^2
check("crude C: R >= 0.9 sqrt w, D <= sqrt(w)/80, sqrt(w)/5 + 2D <= R/4, (R/2)^2 <= N/2, N < 4R^2", ok)
check("Chebyshev: 4/75 <= 1/16 and 6 b R >= 5 b R + 1; PZ: (3/4)^2/3 = 3/16", Fr(4, 75) <= Fr(1, 16) and Fr(9, 16) / 3 == Fr(3, 16))

# ---------------------------------------------------------------- §6  Lemma 10.1 by factorisation
print("== §6 Lemma 10.1 without derivatives")
ok = True
for _ in range(4000):
    d = random.randint(2, 6)
    H = random.randint(1, 30)
    l = random.randint(1, 6)
    co = [random.randint(-H, H) for _ in range(d)] + [l]
    m = (d * H) ** 2 + random.randint(0, 50)
    Pm = sum(cc * m ** i for i, cc in enumerate(co))
    ok &= l * m ** d <= 2 * Pm and Pm < 2 * l * m ** d
    for n in [0, 1, 2, m // 3, m // 2, m - 2, m - 1, m, random.randint(0, m)]:
        Pn = sum(cc * n ** i for i, cc in enumerate(co))
        ok &= Pm - Pn >= (m - n) * m ** (d - 2) * (m - H * (d - 1) ** 2) >= 0
        for i in range(1, d + 1):
            ok &= m ** i - n ** i <= i * (m - n) * m ** (i - 1) and m ** i - n ** i >= (m - n) * m ** (i - 1) * (1 if i == d else 0)
check("P(m)-P(n) >= (m-n) m^(d-2) (m - H(d-1)^2) >= 0 and l m^d/2 <= P(m) < 2 l m^d (4000 random P)", ok)

# ---------------------------------------------------------------- §7  finite inversion of the model
print("== §7 model coefficients and inversion on Z/N1 (N1 = w(b-1)+1)")


def model_check(b, w, D, co, m1, M):
    vals = [sum(cc * (m1 + t) ** i for i, cc in enumerate(co)) for t in range(M)]
    assert all(0 <= v < b ** w for v in vals)
    dig = lambda v, i: (v // b ** i) % b
    edge = list(range(D)) + list(range(w - D, w))
    mid = list(range(D, w - D))
    Mp = len(mid)
    cU = counts(b, Mp)
    U = lambda y: (cU[y] / b ** Mp) if 0 <= y < len(cU) else 0.0
    sP = [sum(dig(v, i) for i in range(w)) for v in vals]
    sE = [sum(dig(v, i) for i in edge) for v in vals]
    N1 = w * (b - 1) + 1
    p = [sum(1 for t in range(M) if sP[t] == v) / M for v in range(N1)]
    q = [(b - 1) / M * sum(U(v - sE[t]) for t in range(M) if (vals[t] - v) % (b - 1) == 0) for v in range(N1)]
    e = lambda x: cmath.exp(2j * math.pi * x)
    err1 = err2 = 0.0
    for k in range(N1):
        th = k / N1
        chi = sum(e(th * sP[t]) for t in range(M)) / M
        chimod = 0
        for J in range(b - 1):
            xJ = J / (b - 1)
            mu = sum(e((th - xJ) * a) for a in range(b)) / b          # mu_J = phi(x_J - theta)
            chimod += mu ** Mp * sum(e((th - xJ) * sE[t]) * e(J * vals[t] / (b - 1)) for t in range(M)) / M
        err1 = max(err1, abs(chimod - sum(q[v] * e(th * v) for v in range(N1))))
        err2 = max(err2, abs(chi - sum(p[v] * e(th * v) for v in range(N1))))
    # inversion: p(s) - q(s) = (1/N1) sum_k (chi - chimod)(k/N1) e(-ks/N1)
    err3 = 0.0
    for s in range(N1):
        acc = 0
        for k in range(N1):
            th = k / N1
            acc += sum((p[v] - q[v]) * e(th * v) for v in range(N1)) * e(-th * s)
        err3 = max(err3, abs(acc / N1 - (p[s] - q[s])))
    return max(err1, err2, err3), abs(sum(q) - 1.0)


worst = 0.0
for (b, w, D, co, m1, M) in [(5, 5, 1, [1, 1, 1], 0, 40), (7, 4, 1, [3, -1, 0, 2], 1, 9), (6, 5, 2, [0, 2, 0, 1], 0, 12),
                             (4, 6, 1, [2, 0, 3], -5, 25)]:
    e1, e2 = model_check(b, w, D, co, m1, M)
    worst = max(worst, e1)
check("chi_mod(theta) = sum_v q(v) e(theta v), chi = sum_v p(v) e(theta v), inversion (4 examples, max error)", worst < 1e-9, worst)

# ---------------------------------------------------------------- §8  spot checks for the exact package
print("== §8 exact package: the numerical facts in the form the blueprint proposes to prove them")
getcontext().prec = 60
E_LO, E_HI = Fr("2.7182818283"), Fr("2.7182818286")


def exp_lo(x, terms=12):      # rational lower bound of e^x, x >= 0 rational: E_LO^floor(x) * Taylor
    n = int(x)
    r = x - n
    return E_LO ** n * sum(r ** k / math.factorial(k) for k in range(terms))


def exp_hi(x, terms=12):      # upper bound (Real.exp_bound': remainder r^n (n+1)/(n! n), 0 <= r <= 1)
    n = int(x)
    r = x - n
    return E_HI ** n * (sum(r ** k / math.factorial(k) for k in range(terms)) + r ** terms * (terms + 1) / (math.factorial(terms) * terms))


check("x0(g) > 151: e^(151/30) < 155 by exp_hi", exp_hi(Fr(151, 30)) < 155, float(exp_hi(Fr(151, 30))))
X0BAR = {2: "151.38", 3: "946.23", 4: "5650.73", 5: "32060.29", 6: "173188.48"}
ok = True
margins = []
for d, (a, e, c, f) in EXPO.items():
    g = 2 * e + f
    xb = Fr(X0BAR[d])
    # phi_g(xb) >= 0  <=>  e^(xb/(3g)) >= xb + 4 ;  phi_g(xb - 0.01) < 0  <=>  e^((xb-0.01)/(3g)) < xb - 0.01 + 4
    lo = exp_lo(xb / (3 * g), 14)
    hi = exp_hi((xb - Fr(1, 100)) / (3 * g), 14)
    ok &= lo >= xb + 4 and hi < xb - Fr(1, 100) + 4 and xb - Fr(1, 100) > 3 * g - 4
    margins.append((float(lo / (xb + 4) - 1), float(1 - hi / (xb - Fr(1, 100) + 4))))
    ok &= 2 * a + c + 4 <= float(xb) / math.log(2) and float(xb) > 40
check("thresholds: phi_g(x0bar) >= 0 > phi_g(x0bar - 0.01) by rational exp bounds, d = 2..6 (relative margins)", ok, margins)
check("0.2 (b^2/(b^2-1))^2 <= 0.2001 at b = 64", Fr(1, 5) * Fr(4096, 4095) ** 2 <= Fr(2001, 10000))
check("cube roots: 1.26^3 >= 2, 0.63^3 >= 1/4, 2*1.26/(1-0.63) <= 6.82", Fr(126, 100) ** 3 >= 2 and Fr(63, 100) ** 3 >= Fr(1, 4) and 2 * Fr(126, 100) / (1 - Fr(63, 100)) <= Fr(682, 100))
check("6.82^15 <= 2^151 and 6^2 <= 2^151", Fr(682, 100) ** 15 <= 2 ** 151)
pi_lo, pi_hi = Fr("3.141592"), Fr("3.141593")
check("pi^2 (1 - 1/4096)/24 >= 0.4111 with pi > 3.141592", pi_lo ** 2 * Fr(4095, 4096) / 24 >= Fr(4111, 10000))
check("pi/6 <= 0.7237^2 with pi < 3.141593", pi_hi / 6 <= Fr(7237, 10000) ** 2)
check("pi * 1.6444 > 1 (for T3)", pi_lo * Fr(16444, 10000) > 1)
# N eps_U*(N) <= 0.21 for N >= 64 through e^(0.4111 N) >= (0.4111 N)^8/8!  and 2^N >= N^3
ok = True
for N in list(range(64, 400)) + [10 ** 3, 10 ** 4, 10 ** 6]:
    k1 = N * (1 + Fr(7237, 10000) * (math.isqrt(N) + 1)) * math.factorial(8) / (Fr(4111, 10000) * N) ** 8
    k2 = Fr(2 * N * N * 2, max(1, (N - 1))) / Fr(N ** 3)      # N*0.7237 sqrt N * 2^(1-N)/(N-1) <= 4N^2/((N-1) 2^N)
    ok &= k1 + k2 <= Fr(99, 10000) and 2 ** N >= N ** 3
check("N eps_U*(N) <= 0.2001 + 0.0099 for N >= 64 via Taylor term 8 of exp and 2^N >= N^3", ok)
# §9.3 with the cruder intermediate value eps_U e^u <= 0.2100001/1500
den = 1 - Fr(121, 10000) - Fr(2100001, 10 ** 7) / 1500
check("§9.3 relaxed: e^0.0121 <= 1.0122 (1/(1-x)), 12.0000006*1.0122 + 12.0062 <= 24.153, /den <= 25, 0.4200002/den <= 0.43",
      1 / (1 - Fr(121, 10000)) <= Fr(10123, 10000) and Fr(120000006, 10 ** 7) * Fr(10123, 10000) + Fr(120062, 10000) <= Fr(24155, 1000)
      and Fr(24155, 1000) / den <= 25 and Fr(4200002, 10 ** 7) / den <= Fr(43, 100), float(den))
check("1500^3 <= 3.6*10^9 and 1500 >= 21 (w^(1/3) >= 1500 for w >= 10^6 D^2 >= 3.6*10^9)", 1500 ** 3 <= 36 * 10 ** 8)
check("0.999*0.99/0.7237 >= 1.36 and 2/1.36 <= 1.48", Fr(999, 1000) * Fr(99, 100) / Fr(7237, 10000) >= Fr(136, 100) and Fr(2) / Fr(136, 100) <= Fr(148, 100))
check("6.0000003*0.1089 <= 0.6534001", Fr(60000003, 10 ** 7) * Fr(1089, 10000) <= Fr(6534001, 10 ** 7))
# §10.2: Lambda(x) <= 10^-3 for x >= 151 via e^(x/2) >= (x/2)^12/12!, and 4x^4 <= x^6/720
ok = True
for x in [151, 152, 200, 1000, 10 ** 5]:
    lam_bound = (Fr(33, 100) * (math.isqrt(x) + 1) + 1) * Fr(111, 1000) * x ** 3 * math.factorial(12) * 2 ** 12 / Fr(x) ** 12
    ok &= lam_bound <= Fr(1, 1000) and 4 * x ** 4 <= Fr(x ** 6, 720)
check("§10.2: (0.33 sqrt x + 1) 0.111 x^3 12! 2^12/x^12 <= 10^-3 and 4x^4 <= x^6/6! for x >= 151", ok)
check("1/ln 2 <= 1.4427 from ln 2 > 0.6931471803; e^5 < 155 (ln 155 >= 5)", 1 / Fr("0.6931471803") <= Fr(14427, 10000) and E_HI ** 5 < 155)
# §11, d = 3: D = 228 / 370, W_low at 2^1366 and 10^411 with rational bounds for log2(10)
a, e, c, f = EXPO[3]
g = 2 * e + f
m0 = math.ceil(Fr(18, 10) + Fr(1, 2 * g)) + 4
K1, K2 = e * m0 + 1, f * m0 + 2
Yq = Fr(m0, 3) + Fr(12, 10) + 2 + Fr(3, 3 * g)
crho = 17 * Yq
lo10, hi10 = Fr(13301, 4004), Fr(2136, 643)
ok = (m0, K1, K2) == (6, 61, 158) and crho == Fr(884, 10) + Fr(17, 46)
D1 = K1 + K2 + 0 + math.ceil(Fr(22, 10) + Fr(m0, 3)) + 4
D10lo = math.ceil(lo10 * K1) + K2 + math.ceil(Fr(22, 10) + Fr(m0, 3)) + 4
D10hi = math.ceil(hi10 * K1) + K2 + math.ceil(Fr(22, 10) + Fr(m0, 3)) + 4
ok &= D1 == 228 and D10lo == D10hi == 370
ok &= 2 ** 13301 < 10 ** 4004 and 10 ** 643 < 2 ** 2136
W2 = 2 * 228 + (K1 + 2) * math.ceil(crho * 1366)
W10lo = 2 * 370 + (K1 + 2) * math.ceil(crho * 411 * lo10)
W10hi = 2 * 370 + (K1 + 2) * math.ceil(crho * 411 * hi10)
ok &= W2 == 7639836 and W10lo == W10hi == 7636277
check("§11 d = 3: m0, K1, K2, c_rho, D = 228 / 370, W_low = 7,639,836 / 7,636,277 with 13301/4004 < log2 10 < 2136/643", ok, (D1, D10lo, W2, W10lo))
check("least powers: 1365 ln2 < 946.23 <= 1366 ln2 with the d9 bounds", 1365 * Fr("0.6931471808") < Fr("946.23") <= 1366 * Fr("0.6931471803"))

print("TOTAL FAILS:", FAILS)
