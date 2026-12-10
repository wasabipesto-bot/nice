#!/usr/bin/env python3
"""check.py -- numerical checks for C10D/PROOF.md (Part I: top-coefficient inverse theorem W_d;
Part II: Theorem S_P for a general integer polynomial in prime-power bases).

Run:  timeout 300 nice -n 19 python3 -I -u check.py > check_out.txt
Sections (cited in PROOF.md as [§x]):
  [I]   Part I exponent arithmetic, exact integers/Fractions, d <= 6: the recursion, every inequality of the
        induction step (main case and both small-M branches), closed forms, the SKETCH recursion for comparison
  [I2]  the differencing identity (exact, degrees 4, 5), van der Corput Lemma 4.2 (numerically, degrees 4, 5),
        Dirichlet's lemma (exact Fractions)
  [B]   B0(d) for d = 2..6: the zero x0 of x - 3g ln(x + 4), rounded UP, verified in 60-digit Decimal; side
        conditions 2a + c + 4 <= log2 b
  [P]   every changed inequality of Part II at extreme parameters, d = 2..6 (A, L = log2 b, a', kappa0 grids)
  [K]   the kill criterion at d = 3, P = X^3, a' = 0: D, W_low against PROOF-NX for kappa0 <= 10
  [C]   the Corollary: W_low <= w and lambda <= 1e-3 when w >= b (a' <= log2 b), d = 2..6; the d = 3 numbers
  [8]   S3 Sec. 8.4 recomputed for D >= 60 (the least D of Part II): exact eps(b,w,s) <= 25 lambda + 0.43 w^(-1/3)
  [1]   product formula and exact inversion (S3 Sec. 2 with P(n) for n^3) at toy size, b = 5, 7, 8, 9, degrees 2-4,
        non-monic P included, padded values included
  [3]   residue law: s_b(P(n)) = P(n) mod b-1; (b-1) nu_I(s) in R_P(s)[1 -+ (b-1)/M] exactly
  [M]   m0(P) = (dH)^2: P(n) <= P(m) for 0 <= n <= m and a_d m^d / 2 <= P(m) < 2 a_d m^d, exact integers
"""
import cmath
import math
import random
import time
from decimal import Decimal, getcontext
from fractions import Fraction as Fr

T0 = time.time()
FAIL = []


def ok(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  FAIL:", msg)


def cdiv(x):  # exact ceiling of a Fraction / int
    x = Fr(x)
    return -((-x.numerator) // x.denominator)


def clog2(n):  # ceil(log2 n) for integer n >= 1
    return (n - 1).bit_length()


# =====================================================================================================
print("[I] Part I: the recursion for (a_d, e_d, c_d, f_d), exact")
W = {1: (0, 0, 0, 1)}
rows = []
for d in range(2, 7):
    a, e, c, f = W[d - 1]
    ed = 4 * e + 2
    ad = 2 * a + 6 * e + 5 + clog2(d)
    # main case: ||Q g_d|| <= 2^(2a+6e+3f+c+11) delta^-(2f+4e+4) M^-d
    f_main, c_main = 2 * f + 4 * e + 4, 2 * a + 6 * e + 3 * f + c + 11
    # small M, branch 1: M < X1 = 2^(2a+6e+11) delta^-(4e+4)  =>  need e_d + f_d >= d(4e+4), a_d + c_d >= d(2a+6e+11)
    f_s1, c_s1 = d * (4 * e + 4) - ed, d * (2 * a + 6 * e + 11) - ad
    # branch 2: M^(d-1) < X2^(d-1) = 2^(a+3e+c+3f+6) delta^-(2f+2e+2)
    f_s2 = cdiv(Fr(d * (2 * f + 2 * e + 2), d - 1)) - ed
    c_s2 = cdiv(Fr(d * (a + 3 * e + c + 3 * f + 6), d - 1)) - ad
    fd = max(f_main, f_s1, f_s2)
    cd = max(c_main, c_s1, c_s2, 0)
    W[d] = (ad, ed, cd, fd)
    rows.append((d, ad, ed, cd, fd, 2 * ed + fd, (f_main, f_s1, f_s2), (c_main, c_s1, c_s2)))
    # --- every inequality of the induction step, re-verified as exact exponent comparisons ---
    ok(f >= d - 1, "f_{d-1} >= d-1 (M_h^(f-d+1) <= M^(f-d+1))")
    # Q bound: d * 2^(a+3e) * 2^(a+3e+5) <= 2^ad, delta exponent 2e + (2e+2) = ed
    ok(d * 2 ** (2 * a + 6 * e + 5) <= 2 ** ad and 2 * e + 2 * e + 2 == ed, "Q bound d=%d" % d)
    # ||Q g|| <= 64 eps /(eta^2 H), eps = 2^(c+3f) delta^-2f M^-(d-1), eta = 2^-(a+3e+2) delta^(2e+2), H >= M/2
    ok(6 + (c + 3 * f) + 2 * (a + 3 * e + 2) + 1 == c_main and 2 * f + 2 * (2 * e + 2) == f_main, "main constants")
    ok(c_main <= cd and f_main <= fd, "main case within W_d")
    # Dirichlet in small M: 2^-ad delta^ed <= 2^cd delta^-fd M^-d  iff  M^d <= 2^(ad+cd) delta^-(ed+fd)
    ok(ad + cd >= d * (2 * a + 6 * e + 11) and ed + fd >= d * (4 * e + 4), "small-M branch 1")
    ok(Fr(ad + cd) >= Fr(d * (a + 3 * e + c + 3 * f + 6), d - 1) and
       Fr(ed + fd) >= Fr(d * (2 * f + 2 * e + 2), d - 1), "small-M branch 2")
    # X1 gives: delta^2 M >= 4, M >= 2, M - 1 >= 2^(2a+6e+10) delta^-(4e+4) = 64/eta^2
    ok(2 * a + 6 * e + 11 >= 2 and 4 * e + 4 >= 2, "X1 => delta^2 M >= 4")
    ok(2 * (a + 3 * e + 2) + 6 == 2 * a + 6 * e + 10, "64/eta^2 exponent")
    # eps <= eta/16  iff  M^(d-1) >= 2^(a+3e+c+3f+6) delta^-(2f+2e+2)
    ok((c + 3 * f) + (a + 3 * e + 2) + 4 == a + 3 * e + c + 3 * f + 6, "eps <= eta/16 exponent")
print("   d  a_d  e_d  c_d  f_d  g=2e+f   f-branches(main,s1,s2)   c-branches(main,s1,s2)")
for r in rows:
    print("  %2d %4d %4d %4d %4d %6d   %-24s %s" % r)
# closed forms and the properties used in Part II
for d in range(2, 7):
    a, e, c, f = W[d]
    ok(3 * e == 2 * (4 ** (d - 1) - 1), "e_d closed form")
    ok(f == (d - 1) * e + 2 * d, "f_d = (d-1) e_d + 2d")
    ok(f >= d and f >= e and 2 * e + f >= 10, "f >= d, f >= e, g >= 10")
print("  closed forms: e_d = (2/3)(4^(d-1) - 1), f_d = (d-1) e_d + 2d (d = 2..6): checked")
# SKETCH's recursion: e same; f_d = max(2f + 4e + 4, d(4e + 4)), f_1 = 1
fs, es = {1: 1}, {1: 0}
for d in range(2, 7):
    es[d] = 4 * es[d - 1] + 2
    fs[d] = max(2 * fs[d - 1] + 4 * es[d - 1] + 4, d * (4 * es[d - 1] + 4))
print("  SKETCH: e = %s, f = %s, 2e+f = %s" % ([es[d] for d in range(2, 7)], [fs[d] for d in range(2, 7)],
                                               [2 * es[d] + fs[d] for d in range(2, 7)]))
print("  here:   e = %s, f = %s, 2e+f = %s" % ([W[d][1] for d in range(2, 7)], [W[d][3] for d in range(2, 7)],
                                               [2 * W[d][1] + W[d][3] for d in range(2, 7)]))
# C10 Prop 4.5 top-coefficient constants for comparison (Steps 1-2 only): 2^31 delta^-10, 2^82 delta^-28 (M >= 2^35 delta^-12)

# =====================================================================================================
print("\n[I2] differencing identity (exact), Lemma 4.2 (numerical), Dirichlet (exact)")
rng = random.Random(2026)


def polyval(co, x):  # co[i] = coefficient of x^i
    v = 0
    for cc in reversed(co):
        v = v * x + cc
    return v


def shift_diff(co, h):
    """coefficients of m -> P(m+h) - P(m) (exact, binomial expansion)."""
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
        ok(dc[d] == 0 and dc[d - 1] == d * co[d] * h, "Delta_h top coefficient d=%d" % d)
        for x in range(-3, 4):
            ok(polyval(dc, x) == polyval(co, x + h) - polyval(co, x), "Delta_h values")
print("  Delta_h P has degree <= d-1 and top coefficient d*gamma_d*h: 60 random rational P (d = 4, 5), exact")
worst = 0.0
for d in (4, 5):
    for trial in range(40):
        M = rng.choice([1, 2, 3, 17, 64, 200, 500])
        co = [rng.random() for _ in range(d + 1)]
        if trial % 4 == 0:  # near a rational: large sums
            co[d] = Fr(rng.randint(0, 6), 7) + 1e-9 * rng.random()
            co[d] = float(co[d])
        vals = [polyval(co, m) for m in range(M)]
        S = sum(cmath.exp(2j * math.pi * v) for v in vals)
        rhs = M
        for hh in range(1, M):
            Sh = sum(cmath.exp(2j * math.pi * (vals[m + hh] - vals[m])) for m in range(M - hh))
            rhs += 2 * abs(Sh)
        ok(abs(S) ** 2 <= rhs + 1e-6, "Lemma 4.2 d=%d M=%d" % (d, M))
        worst = max(worst, abs(S) ** 2 / rhs)
print("  Lemma 4.2 |S|^2 <= M + 2 sum|S_h|: 80 cases (d = 4, 5; M <= 500), max ratio %.4f" % worst)
for trial in range(300):
    gam = Fr(rng.randint(0, 10 ** 9), rng.randint(1, 10 ** 9))
    N = rng.randint(1, 300)
    best = min(abs(Q * gam - round(Q * gam)) for Q in range(1, N + 1))
    ok(best <= Fr(1, N + 1), "Dirichlet")
print("  Dirichlet: some 1 <= Q <= N has ||Q gamma|| <= 1/(N+1): 300 random rationals, exact")

# =====================================================================================================
print("\n[B] B0(d): least B >= 2 with 3g ln(ln B + 4) <= ln B (and side conditions); x0 rounded UP")
getcontext().prec = 60


def phiD(x, g):
    x = Decimal(x)
    return x - 3 * g * (x + 4).ln()


X0 = {}
for d in range(2, 7):
    a, e, c, f = W[d]
    g = 2 * e + f
    lo, hi = float(3 * g - 4), 1e7  # phi' > 0 beyond 3g - 4
    ok(phiD(lo, g) < 0, "phi < 0 at its minimum")
    for _ in range(200):
        mid = (lo + hi) / 2
        if float(phiD(mid, g)) < 0:
            lo = mid
        else:
            hi = mid
    xu = math.ceil(hi * 100) / 100  # rounded up to 0.01: safe (B0 <= e^xu)
    ok(phiD(xu, g) > 0 and phiD(xu - 0.01, g) < 0, "x0 bracket d=%d" % d)
    ok(phiD(math.log(2), g) < 0, "phi(ln 2) < 0")
    X0[d] = xu
    L0 = xu / math.log(2)
    side = 2 * a + c + 4
    ok(L0 >= side, "side condition L >= 2a + c + 4 at d=%d" % d)
    ok(xu >= 40, "ln b >= 40 (13.62 <= b^(1/15))")
    print("  d=%d g=%4d: x0 in (%.2f, %.2f] -> B0(d) = e^%.2f = 2^%.1f = 10^%.1f (rounded up); "
          "phi(x0^) = %.4f; side 2a+c+4 = %d <= log2 B0" % (d, g, xu - 0.01, xu, xu, L0, xu / math.log(10),
                                                             float(phiD(xu, g)), side))
# B0 of PROOF-PRIMES (g = 388) for comparison
lo, hi = 1160.0, 20000.0
for _ in range(200):
    mid = (lo + hi) / 2
    if float(phiD(mid, 388)) < 0:
        lo = mid
    else:
        hi = mid
XOLD = hi
print("  PROOF-PRIMES (g = 388): x0 = %.4f (10812.159 there)" % XOLD)
ok(abs(XOLD - 10812.159) < 0.01, "old B0 reproduced")

# =====================================================================================================
print("\n[P] Part II changed inequalities at extreme parameters, d = 2..6")
LN2 = math.log(2)


def params(d, A, ap, k0, L=None):
    a, e, c, f = W[d]
    g = 2 * e + f
    A = Fr(A)
    m0 = cdiv(Fr(9, 5) * A + Fr(2 * ap + k0, 2 * g)) + 4
    K1 = e * m0 + ap + 1
    K2 = f * m0 + k0 + 1
    tau1 = Fr(2 * ap + k0 + 2, 3 * g)
    Y = Fr(m0, 3) + Fr(6, 5) * A + 2 + tau1
    D = K1 + K2 + ap + cdiv(Fr(11, 5) * A + Fr(m0, 3)) + 4
    c1 = 17 * Y
    p0 = 2 * e * m0 + 2 * ap + 1
    s0 = f * m0 + k0 + 1
    out = dict(a=a, e=e, c=c, f=f, g=g, m0=m0, K1=K1, K2=K2, tau1=tau1, Y=Y, D=D, c1=c1, p0=p0, s0=s0)
    if L is not None:
        out["Wlow"] = 2 * D + (K1 + 2) * math.ceil(float(c1) * L)
    return out


margins = {}


def upd(k, v):
    if k not in margins or v < margins[k]:
        margins[k] = v


Agrid = [Fr(1), Fr(10001, 10000), Fr(10, 9), Fr(13, 10), Fr(5, 3), Fr(2), Fr(37, 10), Fr(5), Fr(10), Fr(472, 10),
         Fr(100), Fr(1000), Fr(10 ** 6), Fr(10 ** 9)]
ncase = 0
for d in range(2, 7):
    g0 = 2 * W[d][1] + W[d][3]
    LB = X0[d] / LN2
    for L in [x for x in [LB, LB * 1.0001, LB * 1.5, 1e4, 1e6, 1e9] if x >= LB]:
        lnb = L * LN2
        G = lnb + 4
        logbG = math.log(G) / lnb
        upd("(K): 1/(3g) - log_b G", 1 / (3 * g0) - logbG)
        for A in Agrid:
            for ap in sorted({0, 1, 2, 10, 1000, int(L)}):
                for k0 in sorted({1, 2, d + 1, g0}):
                    p = params(d, A, ap, k0, L)
                    a, c, e, f, g = p["a"], p["c"], p["e"], p["f"], p["g"]
                    D, K1, K2, m0, Y = p["D"], p["K1"], p["K2"], p["m0"], p["Y"]
                    ncase += 1
                    upd("L - a (Q_T0 <= b^K1)", L - a)
                    upd("L - (c+1) (V_T0 <= b^K2)", L - (c + 1))
                    upd("1 - (2a+c+4)/L (p_T + s_T)", 1 - (2 * a + c + 4) / L)
                    upd("D - p0", D - p["p0"])
                    upd("D - s0", D - p["s0"])
                    upd("2D - p0 - s0", 2 * D - p["p0"] - p["s0"])
                    upd("D - (K1+K2+2)", D - (K1 + K2 + 2))
                    upd("D - (K2+4)", D - (K2 + 4))
                    upd("D - (K1+1)", D - (K1 + 1))
                    # (i): D - K2 >= A + Y + log_b(2 pi)
                    upd("(i) D-K2-(A+Y+log_b 2pi)", float(D - K2 - A - Y) - math.log2(2 * math.pi) / L)
                    # E_small exponent: log_b 13.62 + 1 + (3+2a'+k0) log_b G - 2m0/3 <= -1.2A - 1.5
                    for lg in (logbG, 1 / (3 * g)):
                        es = math.log(13.62) / lnb + 1 + (3 + 2 * ap + k0) * lg - 2 * m0 / 3
                        upd("E_small: (-1.2A-1.5) - exp", float(-Fr(6, 5) * A - Fr(3, 2)) - es)
                        eb = math.log(12) / lnb + (p["p0"] + p["s0"]) * lg - float(Y)
                        upd("E_big: (-1.2A-1.5) - exp", float(-Fr(6, 5) * A - Fr(3, 2)) - eb)
                    # algebraic forms used in the text
                    upd("2m0/3 - (1.2A + (2a'+k0)/(3g) + 8/3)", float(Fr(2 * m0, 3) - (Fr(6, 5) * A +
                                                                       Fr(2 * ap + k0, 3 * g) + Fr(8, 3))))
                    upd("p0+s0 - (g m0 + 2a'+k0+2) (=0)", -abs(p["p0"] + p["s0"] - (g * m0 + 2 * ap + k0 + 2)))
                    # (iii): M' >= (K1+2) ceil(c1 L) >= K1 + 2 + Y
                    upd("(iii) (K1+2)ceil(c1 L) - (K1+2+Y)", float((K1 + 2) * math.ceil(float(p["c1"]) * L) -
                                                                 (K1 + 2 + Y)))
print("  %d parameter sets (d, L, A, a', kappa0); least margins (all must be >= 0):" % ncase)
for k in sorted(margins):
    print("    %-42s %.6g" % (k, margins[k]))
    ok(margins[k] >= 0, k)
ok(17 * 0.04082 >= LN2 and 0.04082 <= -math.log(0.96), "(ii) 17 * 0.04082 >= ln 2")
c13 = 4 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3))
ok(c13 <= 13.62, "13.62")
print("  (ii): 17*0.04082 = %.5f >= ln 2; 0.04082 <= ln(1/0.96) = %.7f; 4*2^(1/3)/(1-2^(-2/3)) = %.5f <= 13.62"
      % (17 * 0.04082, -math.log(0.96), c13))

# =====================================================================================================
print("\n[K] kill criterion: d = 3, P = X^3, a' = 0 against PROOF-NX (kappa0 <= 10)")


def nx_params(A):
    A = Fr(A)
    a = cdiv(A)
    m0 = cdiv(Fr(9, 5) * A) + 4
    K1 = 78 * m0 + 1
    D = 311 * m0 + 3 * a + 5
    c1 = 17 * (Fr(m0, 3) + Fr(6, 5) * A + 2)
    return m0, K1, D, c1


worstD, worstW = 0.0, 0.0
LBOLD = XOLD / LN2
for A in Agrid + [Fr(k, 90) for k in range(90, 400)]:
    m0o, K1o, Do, c1o = nx_params(A)
    for k0 in range(1, 11):
        for L in [X0[3] / LN2, LBOLD, 2e4, 1e6, 1e9]:
            p = params(3, A, 0, k0, L)
            Wo = 2 * Do + (K1o + 2) * math.ceil(float(c1o) * L)
            ok(p["D"] <= Do, "D_new <= D_NX")
            ok(p["Wlow"] <= Wo, "W_low_new <= W_low_NX")
            ok(p["m0"] <= m0o + 1, "m0_new <= m0_NX + 1")
            worstD = max(worstD, p["D"] / Do)
            worstW = max(worstW, p["Wlow"] / Wo)
print("  over %d values of A in [1, 1e9], kappa0 = 1..10, L from log2 B0(3) to 1e9:" % (len(Agrid) + 310))
print("  max D_new/D_NX = %.4f, max W_low_new/W_low_NX = %.4f (both < 1: the new theorem applies wherever NX does,"
      " with smaller error)" % (worstD, worstW))
p1 = params(3, 1, 0, 1, LBOLD)
print("  A = 1, kappa0 = 1: m0 = %d, K1 = %d, K2 = %d, D = %d (NX: 1874), c1 = %.4f (NX: 88.4), "
      "K1 + 2 = %d (NX: 471)" % (p1["m0"], p1["K1"], p1["K2"], p1["D"], float(p1["c1"]), p1["K1"] + 2))
ok(p1["D"] == 228 and p1["K1"] == 61 and p1["K2"] == 158, "d=3 A=1 numbers")

# =====================================================================================================
print("\n[C] Corollary: w >= b (A = log_b w), kappa0 = 1, a' <= log2 b => W_low(A,b) <= w and lambda <= 1e-3")
for d in range(2, 7):
    worstW, worstlam = -1e300, -1e300
    for lnb in [x for x in [X0[d], X0[d] * 1.01, 2 * X0[d], 10 * X0[d], 1e5, 1e7] if x >= X0[d]]:
        L = lnb / LN2
        for A in [Fr(1), Fr(1001, 1000), Fr(3, 2), Fr(2), Fr(10), Fr(100), Fr(10 ** 4), Fr(10 ** 6)]:
            x = float(A) * lnb  # ln w
            for ap in sorted({0, 1, 7, int(L)}):
                p = params(d, A, ap, 1, L)
                worstW = max(worstW, math.log(p["Wlow"]) - x)  # must be <= 0
                C = 0.33 * math.sqrt(x)
                lam_ln = math.log(C + 1) + math.log(p["D"]) - x / 2
                worstlam = max(worstlam, lam_ln - math.log(1e-3))
    ok(worstW <= 0 and worstlam <= 0, "Corollary (alpha) d=%d" % d)
    print("  d=%d: max ln(W_low/w) = %.1f, max ln(lambda/1e-3) = %.1f (both < 0)" % (d, worstW, worstlam))
# the analytic bounds used in the text: D <= (6.85 g + 17) x, W_low <= 4 x^4 <= e^x for x = ln w >= x0(d)
for d in range(2, 7):
    g = 2 * W[d][1] + W[d][3]
    for lnb in [x for x in [X0[d], 3 * X0[d], 1e5, 1e7] if x >= X0[d]]:
        L = lnb / LN2
        for A in [Fr(1), Fr(2), Fr(50), Fr(10 ** 5)]:
            x = float(A) * lnb
            for ap in sorted({0, 1, int(L)}):
                p = params(d, A, ap, 1, L)
                ok(p["D"] <= (6.85 * g + 17) * x, "D <= (6.85g+17)x")
                ok(p["Wlow"] <= 4 * x ** 4, "W_low <= 4x^4")
    ok(math.log(4) + 4 * math.log(X0[d]) < X0[d], "4x^4 < e^x at x0")
print("  D <= (6.85g + 17) ln w and W_low <= 4 (ln w)^4 < w: checked on the grid, d = 2..6")
# d = 3, a' = 0 numbers
Dmax = 0
for k in range(0, 5001):
    A = 1 + Fr(k, 50)
    p = params(3, A, 0, 1)
    ok(p["D"] <= Fr(676, 10) * A + Fr(1901, 10), "D <= 67.6A + 190.1")
    Dmax = max(Dmax, float(p["D"] - Fr(676, 10) * A))
print("  d=3, a'=0, kappa0=1: D(1) = %d; D(A) - 67.6A <= %.3f <= 190.1 for A in [1, 101] step 1/50"
      % (params(3, 1, 0, 1)["D"], Dmax))
print("  d=3: c1(1) = %.4f, W_low(1, b) = 456 + 63*ceil(%.4f*log2 b); at b = B0(3): %d" %
      (float(params(3, 1, 0, 1)["c1"]), float(params(3, 1, 0, 1)["c1"]), params(3, 1, 0, 1, X0[3] / LN2)["Wlow"]))
for d in (2, 3, 4):
    p = params(d, 1, 0, 1, X0[d] / LN2)
    print("  d=%d, A=1, a'=0, kappa0=1: m0=%d K1=%d K2=%d D=%d c1=%.4f W_low(1,B0(d))=%d; (ii) needs w >= %.4g (C+1)^2"
          % (d, p["m0"], p["K1"], p["K2"], p["D"], float(p["c1"]), p["Wlow"], 1e6 * p["D"] ** 2))

# =====================================================================================================
print("\n[8] S3 Sec. 8.4 for D >= 60: exact eps(b, w, s) <= 25 lambda + 0.43 w^(-1/3) (b -> oo limit, |1-b/(b+1)|<1e-65)")


def epsU(N):
    return 0.2001 / N + (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N) + \
        0.7237 * math.sqrt(N) * 2.0 ** (1 - N) / (N - 1)


def eps_full(w, D, C):
    N = w - 2 * D
    r = w / N
    u = 6 * r * C * C
    npl = 12 * r * C * D / math.sqrt(w)  # |y0| = C b sqrt(w), the extreme
    nmi = npl + 6 * r * D * D / w
    eU = epsU(N) if N < 1e12 else 0.2001 / N
    den = math.exp(-nmi) - eU * math.exp(u)
    if den <= 0:
        return float("inf")
    return (math.expm1(npl) + (-math.expm1(-nmi)) + 2 * eU * math.exp(u)) / den


worst, nc = 0, 0
for D in [60, 61, 100, 228, 1000, 10 ** 4, 10 ** 6, 10 ** 8, 10 ** 12]:
    for lam in [1e-3, 3e-4, 1e-5]:
        for Cmode in ["0", "1", "mid", "max"]:
            C = {"0": 0.0, "1": 1.0, "mid": 2.0}.get(Cmode)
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
print("  %d extreme cases (D from 60 to 1e12, lambda = 1e-3 at its extreme), worst exact/simplified = %.4f" % (nc, worst))
wmin = 1e6 * 60 ** 2
r = 1 / (1 - 2 / (1e6 * 60))
print("  w >= 1e6 D^2 >= %.3g; r = w/N <= %.10f; w^-0.3465999 <= %.3g; 0.21 w^-0.3466 <= %.3g; "
      "6r*0.1089 = %.8f <= 0.6534001" % (wmin, r, wmin ** -0.3465999, 0.2100001 * wmin ** -0.3465999, 6 * r * 0.1089))
ok(6 * r * 0.1089 * (1 + 1e-60) <= 0.6534001 and 12 * r <= 12.0000006, "8.4 constants with D >= 60")
num = 12.0000006 * math.exp(0.0121) + 12.0062
den = 1 - 0.0121 - 0.2100001 * wmin ** -0.3465999
print("  numerator coefficient %.5f, denominator >= %.5f: quotient <= %.4f lambda + %.4f w^-1/3" %
      (num, den, num / den, 0.4200002 / den))
ok(num / den <= 25 and 0.4200002 / den <= 0.43, "8.4 quotient")
ok(wmin >= 6600 and 0.999 * 0.99 / 0.7237 >= 1.36 and 2 / 1.36 <= 1.48, "8.5 constants")

# =====================================================================================================
print("\n[1] product formula and exact inversion for a general P (S3 Sec. 2 with P(n)), toy sizes")


def e_(x):
    return cmath.exp(2j * math.pi * x)


def phi1(t, b):
    return sum(e_(-d * t) for d in range(b)) / b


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


def toy(b, co, m, D, seed, label):
    """I = {0..m-1}, w = number of base-b digits of P(m)."""
    rng = random.Random(seed)
    P = lambda n: polyval(co, n)
    w = ndigits(P(m), b)
    I = list(range(m))
    M = len(I)
    vals = [P(n) for n in I]
    assert all(0 <= v < b ** w for v in vals)
    npad = sum(1 for v in vals if v < b ** (w - 1))
    Mp = w - 2 * D
    edge = list(range(D)) + list(range(w - D, w))
    mid = list(range(D, w - D))
    dg = [digs(v, b, w) for v in vals]
    sb = [sum(x) for x in dg]
    sedge = [sum(x[i] for i in edge) for x in dg]
    for v, s in zip(vals, sb):
        ok(s % (b - 1) == v % (b - 1), "s_b(P(n)) = P(n) mod b-1")
    bw = b ** w
    Z = [sum(e_(h * v / bw) for v in vals) / M for h in range(bw)]
    shifts = [[(b ** i * h) % bw for i in range(w)] for h in range(bw)]

    def table(cen):  # phi1(j/b^w - cen) for all j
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
        muJ = phi1(xJ - th, b)  # mu(y) = phi1(-y)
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
    for q in range(NP):
        th = q / NP
        tot = 0j
        for J in range(b - 1):
            xJ = J / (b - 1)
            tot += phi1(xJ - th, b) ** Mp * sum(e_((th - xJ) * se) * e_(J * v / (b - 1))
                                                for se, v in zip(sedge, vals)) / M
        chimod.append(tot)
    err_inv = 0.0
    for s in range(smax + 1):
        lhs = sum(chimod[q] * e_(-q * s / NP) for q in range(NP)) / NP
        rhs = Fr(0)
        for v, se in zip(vals, sedge):
            if (v - s) % (b - 1) == 0 and 0 <= s - se < len(UM):
                rhs += UM[s - se]
        rhs = (b - 1) * rhs / M
        err_inv = max(err_inv, abs(lhs - float(rhs)))
    print("  b=%d P=%-18s I={0..%d} w=%d (%d of %d values padded) D=%d: |chi-sum|=%.1e max_J|chi_J-sum|=%.1e "
          "Lemma 2.2 err=%.1e" % (b, label, m - 1, w, npad, M, D, err_chi, err_J, err_inv))
    ok(npad > 0, "padding exercised")
    ok(err_chi < 1e-10 and err_J < 1e-10 and err_inv < 1e-10, "toy identities b=%d %s" % (b, label))


toy(5, [1, 1, 1], 40, 1, 1, "n^2+n+1")          # w = 5
toy(7, [3, -1, 0, 2], 10, 1, 2, "2n^3-n+3")      # non-monic, w = 4
toy(8, [3, 0, 0, 0, 1], 13, 1, 3, "n^4+3")       # w = 5
toy(9, [2, 0, 3], 46, 1, 4, "3n^2+2")            # non-monic, 3 | a_d, w = 4
toy(7, [0, 0, 0, 0, 1], 11, 2, 5, "n^4")         # w = 5, D = 2
toy(8, [0, 7, -1, 0, 1], 7, 1, 6, "n^4-n^2+7n")  # w = 4

# =====================================================================================================
print("\n[3] residue law: (b-1) nu_I(s) in R_P(s)[1 - (b-1)/M, 1 + (b-1)/M], exact")
cases = 0
for b in [5, 7, 8, 9, 13, 16, 27, 67, 125]:
    for co in ([0, 0, 0, 1], [3, -1, 0, 2], [0, 7, -1, 0, 1], [2, 0, 3], [1, 0, 0, 0, 0, 5], [0, 0, b - 1]):
        R = [0] * (b - 1)
        for x in range(b - 1):
            R[polyval(co, x) % (b - 1)] += 1
        for (m1, M) in [(0, 1), (0, 7), (0, 3 * b + 2), (5, 40 * b + 1), (17, 1000)]:
            cnt = [0] * (b - 1)
            for n in range(m1, m1 + M):
                cnt[polyval(co, n) % (b - 1)] += 1
            for s in range(b - 1):
                lhs = Fr((b - 1) * cnt[s], M)
                ok(abs(lhs - R[s]) <= Fr(R[s] * (b - 1), M), "nu bracket")
                if R[s] == 0:
                    ok(cnt[s] == 0, "R_P(s) = 0 => no n")
            cases += 1
print("  %d (b, P, I) cases, every s: bracket holds; R_P(s) = 0 => count 0" % cases)

# =====================================================================================================
print("\n[M] m0(P) = (dH)^2: for m >= m0, P(n) <= P(m) (0 <= n <= m) and a_d m^d/2 <= P(m) < 2 a_d m^d")
cnt = 0
for trial in range(400):
    d = rng.randint(2, 5)
    Hc = rng.choice([1, 2, 5, 30])
    co = [rng.randint(-Hc, Hc) for _ in range(d)] + [rng.randint(1, 6)]
    if trial % 5 == 0:
        co[:d] = [-Hc] * d  # most negative lower terms
    if trial % 7 == 0:
        co[d - 1] = Hc
    H = max([1] + [abs(x) for x in co[:d]])
    m0P = (d * H) ** 2
    ad = co[d]
    top = max(m0P * 3 + 1, m0P + 30)
    pm, run = [], None
    for n in range(0, top + 1):  # prefix maxima of P(0..n)
        v = polyval(co, n)
        run = v if run is None else max(run, v)
        pm.append(run)
    for m in list(range(m0P, m0P + 25)) + [top]:
        Pm = polyval(co, m)
        ok(2 * Pm >= ad * m ** d and Pm < 2 * ad * m ** d, "P(m) vs a_d m^d")
        ok(pm[m] == Pm, "max_{n<=m} P(n) = P(m)")
        cnt += 1
print("  %d (P, m) cases with d = 2..5, heights up to 30, a_d up to 6: all hold" % cnt)

print("\nelapsed %.1f s; %s" % (time.time() - T0, "ALL OK" if not FAIL else "FAILURES: %d" % len(FAIL)))
if FAIL:
    raise SystemExit(1)
