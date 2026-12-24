#!/usr/bin/env python3
"""Round 11 design: the consumer check.  Every chain of constants of the consumer legs is recomputed here from the
FROZEN STATEMENTS ALONE (sketch/round11/R11Layer.lean, R11Eight.lean, and the round-10 layer they reuse).

WHAT THIS SCRIPT ASSUMES (and nothing else):
  package   Lumen.Address.high / low : an end >= E gives the Window of length E (squares A..A+E-5, cubes lo..hi)
  X1 cert1 / Y1 cert_cross :  V(0)/2 <= sum_{0<|h|<2m} F(h/b)|U(h)||V(h)| + 8/b^3
  X2 median_mass           :  mass-one weights on 2T-1 addresses with sum_h F(h/b)|V(h)| <= 2b/T
  X3 lemma8 / Y2 gauss_gen :  |U(h)| <= sqrt(r)/T (T <= r);  <= r^(3/2)/(T^2 sin^2(pi theta));  = D_T at r = 1
  X5b sq_mass_par          :  the F-weighted mass of the smooth majorant, with the parity weight, <= ((1+1/sqrt2)/2) L m/T
  o2_hL, o3_hL (round 10)  :  L = 1.14 (sine squared), 1.29 (sine), for m >= 16,000,000
  W1 wtab_bound            :  2F(jP/b) <= w_j
  C1 count2P, C2 overlap9, C3 arc_hit, E5 wallW, Z2 xii2_lemma5_val : as frozen
  the definitions E8, T8, Etop, Lw, cdiv of R11Defs / the package.
It does NOT assume any number printed in the text: each number of the text is recomputed and compared.
Floating point is used for the analytic constants (margins are printed; none is below 1e-4 relative except where
said); integer side conditions are exact and scanned over a range of P.

Run: python3 -I consumer_check.py        (a few seconds)
"""
import math
import random
from fractions import Fraction as Fr

P0 = 2000000          # the hypothesis hP2 of every statement
WT = [Fr(x, 1000) for x in (999, 988, 960, 910, 835, 738, 624, 501, 377, 263, 166, 91, 41, 13, 2)]
PI = math.pi
FAIL = []


def chk(name, cond, detail=""):
    print(("  ok   " if cond else "  FAIL ") + name + (("   [" + detail + "]") if detail else ""))
    if not cond:
        FAIL.append(name)


def cdiv(p, q):
    return (p + q - 1) // q


def E8(P):
    return cdiv(5994 * P, 10000)


def T8(P):
    return (E8(P) - 5) // 2


def Etop(P):
    return P + 1030


def Lw(b):
    return cdiv(b, 5)


def Fmin(t):
    t = abs(t)
    return (2 - t + math.sin(PI * t) / PI) / 4 if t <= 2 else 0.0


def DT(T, z):
    s = math.sin(PI * z)
    if abs(s) < 1e-300:
        return 1.0
    return (math.sin(PI * T * z) / (T * s)) ** 2


def w(j):
    return float(WT[j - 1]) if 1 <= j <= 15 else 0.0


# ---------------------------------------------------------------------------------------------------------------
def s0_lengths():
    print("S0. lengths and integer side conditions (exact; scanned over P)")
    rng = random.Random(11)
    Ps = list(range(P0, P0 + 30001)) + [rng.randrange(P0, 10 ** 9) for _ in range(30000)] + \
        [10 ** k + r for k in range(7, 13) for r in range(0, 40)]
    worst = {}

    def upd(key, val):
        if key not in worst or val < worst[key][0]:
            worst[key] = (val, P)

    for P in Ps:
        m = 8 * P
        b = m + 1
        E, T, L = E8(P), T8(P), Lw(b)
        # the text's .29968P < T < .3P, b/T < 26.7 (used in every analytic chain below)
        upd("T - .29968P  (>0)", Fr(T) - Fr(29968, 100000) * P)
        upd(".3P - T  (>0)", Fr(3, 10) * P - T)
        upd("26.7 T - b  (>0)", Fr(267, 10) * T - b)
        upd("E8 - 9  (>=0; high/low need 8, o3_ends 9)", E - 9)
        # 2T-1 cube indices in the high window 2..E-5 (E-6 indices) and 2T-1 addresses in A..A+E-5
        upd("(E-6) - (2T-1)  (>=0)", (E - 6) - (2 * T - 1))
        # pair_shape: u <= Etop-1  =>  v = L-u >= E8;  and a = m (u <= 7) or c in {0, m} (v <= 2) are impossible
        upd("L - (Etop-1) - E8  (>=0)", L - (Etop(P) - 1) - E)
        upd("L - 7 - Etop  (>=0)", L - 7 - Etop(P))
        upd("Etop - E8  (>=0, monotonicity)", Etop(P) - E)
        # top_ends8 from wallW: P + 4qd + 6 with q <= 6, d = 8  <=  Etop
        upd("Etop - (P + 4*6*8 + 6)  (>=0)", Etop(P) - (P + 198))
        # mid_ineq: the longer end B >= ceil(L/2); median half-width T2 = (B-3)//2 on its B-4 addresses
        B = cdiv(L, 2)
        T2 = (B - 3) // 2
        upd("T2 - .3999P  (>0)", Fr(T2) - Fr(3999, 10000) * P)
        upd("(B-4) - (2 T2 - 1)  (>=0)", (B - 4) - (2 * T2 - 1))
        # the segment: positions cut+4 .. cut+min(u,v)-1  (min - 4 positions), min >= E8
        upd("(E8-4) - (2T-1)  (>=0)", (E - 4) - (2 * T - 1))
        upd("P - T  (>=0: gauss_gen's T <= r = P)", P - T)
        upd("5*ceil(L/2) - 4P  (>=0: hlen when the cube end is the longer end)", 5 * B - 4 * P)
        upd("5L - 8P  (>=0: hlen when the cube end is the shorter end)", 5 * L - 8 * P)
        # end_Qodd (EB 2.1): doubled cube interval inset by 162 at both ends has length > P
        upd("2(E-7) - 324 - P  (>0)", 2 * (E - 7) - 324 - P)
    for k, (v, P) in worst.items():
        chk(k, v >= 0 and (("(>0)" not in k) or v > 0), f"smallest value {float(v):.4f} at P = {P}")
    print(f"     ({len(Ps)} values of P: every integer in [{P0}, {P0 + 30000}], 30,000 random below 10^9, 240 near "
          f"powers of ten)")
    print("     the linear trends: T - .29968P >= .00002P - 3, L - Etop + 1 - E8 >= .0006P - 1030.8, T2 - .3999P >= "
          ".0001P - 2.5, 26.7T - b >= .0018P - 81: all increasing in P, so the minimum is at the left end")


# ---------------------------------------------------------------------------------------------------------------
def consts(P):
    m = 8 * P
    b = m + 1
    T = T8(P)
    return m, b, T


def s1_odd_class(P):
    print(f"S1. O1 odd_class8 (EB 1, to 'either I or II'), P = {P}")
    m, b, T = consts(P)
    # P not| h: lemma8 second bound with r = m/gcd(h, m) <= m (x odd, P not| x), median_mass 2b/T, cert1's 8/b^3
    cost = 2 * b * math.sqrt(m) / T ** 2 + 8 / b ** 3
    chk("median cost 2b sqrt(m)/T^2 + 8/b^3 < .357", cost < .357, f"{cost:.6f}")
    tot = .357 + float(sum(WT)) * .019
    chk("sum of the table = 7.508", sum(WT) == Fr(7508, 1000))
    chk(".357 + 7.508*.019 < .5  (so some |U(jP)| >= .019; TIGHTEST of the round)", tot < .5,
        f"{tot:.6f}, margin {.5 - tot:.6f}; with the actual cost {cost + float(sum(WT)) * .019:.6f}")
    # lemma8 third bound, r | 8: .019 <= r^1.5/(T^2 sin^2(pi theta)),  sin(pi theta) >= 2 theta
    th1 = 8 ** .75 / (2 * T * math.sqrt(.019))
    chk("theta <= 8^(3/4)/(2T sqrt(.019)) < .001", th1 < .001, f"{th1:.3e}")
    chk("sin(pi t) >= 3.14 t on [0, .001]", math.sin(PI * .001) >= 3.14 * .001)
    mth = m * 8 ** .75 / (3.14 * T * math.sqrt(.019))
    chk("m theta <= (m/T) 8^(3/4)/(3.14 sqrt(.019)) < 300", mth < 300, f"{mth:.3f}; with 26.7: "
        f"{26.7 * 8 ** .75 / (3.14 * math.sqrt(.019)):.3f}")
    # the relation: r in {2,4,8}: p X = 4P(2N-1) + tau, p = j/gcd(8,j) odd <= 15; r = 1 (j = 8): X = mN + tau
    ok = all((j // math.gcd(8, j)) % 2 == 1 for j in range(1, 16) if j != 8)
    chk("for j != 8, j <= 15: p = j/gcd(8, j) is odd (so q, A, tau odd after dividing by gcd(q, A))", ok)


def Ctab(q, t):
    c = {2: .708, 4: .501, 8: .354}
    tot = 0.0
    for j in range(q, 16, q):
        if j == 8:
            continue
        r = 8 // math.gcd(8, j)
        tot += w(j) * c[r] * min(1.0, (68.1 * q / (j * t)) ** 2)
    return tot


def s2_caseI(P):
    print(f"S2. O2 odd_caseI8 (EB 1.1, 1.2), P = {P}")
    m, b, T = consts(P)
    th = min((.5 - 15 * 300 / m) / q for q in range(1, 16, 2))
    chk("inactive theta >= (.5 - 15*300/m)/q > .03 for q <= 15", th > .03, f"{th:.5f}")
    u = 8 ** 1.5 / (T ** 2 * math.sin(PI * .03) ** 2)
    chk("inactive |U| <= 8^(3/2)/(T^2 sin^2(.03 pi)) < 1e-8", u < 1e-8, f"{u:.3e}")
    chk("8m/(3.14 T) < 68.1", 8 * m / (3.14 * T) < 68.1, f"{8 * m / (3.14 * T):.4f}")
    chk("m/(3.14 T) < 8.52", m / (3.14 * T) < 8.52, f"{m / (3.14 * T):.4f}")
    chk("multipliers 1/sqrt2, 1/2, 1/sqrt8 + 448/T^2 <= .708, .501, .354",
        all(1 / math.sqrt(r) + 448 / T ** 2 <= c for r, c in ((2, .708), (4, .501), (8, .354))))
    rows = [(1, 1, 69, 3.130, 6, 99), (1, 71, 175, .540, 4, 34), (3, 1, 107, .909, 4, 52),
            (3, 109, 173, .177, 4, 21), (5, 1, 147, .429, 4, 29), (7, 1, 157, .228, 4, 20)]
    # exhaustive: every odd q <= 15, odd t <= 299 with C(q, t) >= .142 lies in a row; C is decreasing in t
    covered = True
    for q in range(1, 16, 2):
        prev = None
        for t in range(1, 300, 2):
            c = Ctab(q, t)
            if prev is not None and c > prev + 1e-12:
                covered = False
            prev = c
            if c >= .142 and not any(r[0] == q and r[1] <= t <= r[2] for r in rows):
                covered = False
    chk("the table of EB 1.2 is exhaustive: C(q, t) >= .142 only inside its six rows (q, t odd, t < 300)", covered)
    sin2_cost = (1 + 1 / math.sqrt(2)) / 2 * 1.17 * (m / T) * math.sqrt(m) / T + 8 / b ** 3
    chk("(1+1/sqrt2)/2 < .854", (1 + 1 / math.sqrt(2)) / 2 < .854)
    chk("sine-squared cost ((1+1/sqrt2)/2)(1.17)(m/T)(sqrt(m)/T) + 8/b^3 < .179  (round 10's o2_hL gives 1.14)",
        sin2_cost < .179, f"{sin2_cost:.5f}")
    worst = 0
    for (q, t1, t2, cmax, J, V1) in rows:
        c = Ctab(q, t1)
        F = 1.17 * (8.52 / V1) ** 2 + .36 * ((J - 1) ** -3 + 1 / (2 * (J - 1) ** 2))
        tot = .179 + cmax * F + .000002
        size = q * q * V1 ** 3 + J ** 3 * t2 ** 2
        worst = max(worst, tot)
        chk(f"row q={q}, t={t1}..{t2}: C <= {cmax}; q^2 V1^3 + J^3 t^2 < 2,000,000; .179 + C F + .000002 < .245",
            c <= cmax and size < 2000000 and tot < .245 and J - 1 >= 3,
            f"C = {c:.4f}, size {size}, F = {F:.5f}, total {tot:.5f}")
    dt100 = (m / (3.14 * T * 100)) ** 2
    chk("V(0) >= (1 - D_T(s/m))/2 > .49 when |s|_m >= 100", (1 - dt100) / 2 > .49, f"{(1 - dt100) / 2:.5f}")
    chk(".245 <= .49/2", .245 <= .49 / 2)
    # |s|_m < 100: median_struct, at most six runs, frequency distance >= .12
    chk("100 T/m < 4 (at most six runs)", 100 * T / m < 4, f"{100 * T / m:.4f}")
    chk("1/8 - 15*100/(8b) >= .12", 1 / 8 - 1500 / (8 * b) >= .12)
    vsmall = 6 * (1 / (2 * .12)) / ((T + 1) // 2)
    chk("each active |V| <= 6 (1/(2*.12)) / n2 < .001, and .357 + 7.508*.001 + .000001 < .5",
        vsmall < .001 and .357 + 7.508 * .001 + 1e-6 < .5, f"{vsmall:.2e}")
    return worst


def s3_caseII(P):
    print(f"S3. O3 odd_caseII8 (EB 1.3), P = {P}")
    m, b, T = consts(P)
    v = .357 + .501 * (26.7 / (3.14 * 17)) ** 2 + .000001
    chk("|tau| >= 17: .357 + .501 (26.7/(3.14*17))^2 + .000001 < .5", v < .5, f"{v:.5f}")
    chk("180^3 + 35^3 15^2 < m  (m >= 16,000,000)", 180 ** 3 + 35 ** 3 * 15 ** 2 < 16000000,
        f"{180 ** 3 + 35 ** 3 * 15 ** 2}, margin {(16000000 - 180 ** 3 - 35 ** 3 * 15 ** 2) / 160000:.2f} %")
    chk("odd |tau| <= 15 that are cubes: only 1", [t for t in range(1, 16, 2) if round(t ** (1 / 3)) ** 3 == t] == [1])
    chk("o3_ends (round 10) needs 8 <= m, 9 <= E8 P", E8(P) >= 9)
    for D, tag in ((1.282, "the text's 1.282"), (1.29, "round 10's o3_hL 1.29")):
        cost = (1 + 1 / math.sqrt(2)) / 2 * D * (m / T) * math.sqrt(m) / T + 8 / b ** 3
        near = D * (m / (3.14 * T * 180)) ** 2
        tail = .32 * (35 ** -2 + 1 / 35)
        V0 = 2 / PI - near - tail
        Vm = 2 / (3 * PI) + near + tail + 2 * PI / b
        tot = cost + .501 * Vm + .000001
        chk(f"with {tag}: cost {cost:.5f}; V(0) > {V0:.5f}; |V(m)| < {Vm:.5f}; cost + .501|V(m)| + 1e-6 < V(0)/2",
            tot < V0 / 2, f"{tot:.5f} < {V0 / 2:.5f}, margin {V0 / 2 - tot:.5f}")
    chk("the text's own numbers: V(0) > .623, |V(m)| < .227, .196 + .501*.227 + .000001 < .623/2",
        2 / PI - .003 - .010 > .623 and 2 / (3 * PI) + .003 + .010 + 1e-6 < .227 and
        .196 + .501 * .227 + .000001 < .623 / 2,
        f"V(0) - .623 = {2 / PI - .013 - .623:.5f}")


def s4_ends(P):
    print(f"S4. E1 end_ineq, E2 rel_of_ineq, E3 end_Qodd, E4 even_end_list, E6 top_ends8, P = {P}")
    m, b, T = consts(P)
    e_end = 2 * b * math.sqrt(P) / T ** 2 + 8 / b ** 3
    chk("end error 2b sqrt(P)/T^2 + 8/b^3 < .127  (r = P for even x, P not| h)", e_end < .127, f"{e_end:.6f}")
    # rel_of_ineq, with err <= .127
    d0 = (.5 - .127) / 7.508
    chk("some D_T >= (.5 - .127)/7.508 >= .049", d0 >= .049, f"{d0:.5f}")
    z1 = 1 / (2 * T * math.sqrt(.049))
    chk("z <= 1/(2T sqrt(.049)) < .001", z1 < .001, f"{z1:.2e}")
    z8 = 8 * P / (3.14 * T * math.sqrt(.049))
    chk("8Pz <= 8P/(3.14 T sqrt(.049)) < 40  (so |t| <= 38 before the refinement)", z8 < 40, f"{z8:.3f}")
    dist = (1 - 15 * 40 / (8 * P)) / 15
    chk("at Q not| j the distance is >= (1 - 15*40/(8P))/Q > .06 and D_T < 1e-8",
        dist > .06 and 1 / (T * math.sin(PI * .06)) ** 2 < 1e-8, f"{dist:.5f}, {1 / (T * math.sin(PI * .06)) ** 2:.2e}")
    chk("8P/(3.14 T) < 8.52", 8 * P / (3.14 * T) < 8.52, f"{8 * P / (3.14 * T):.4f}")
    v18 = .127 + 1.65 * (8.52 / 18) ** 2 + .000001
    chk("|t| >= 18: .127 + 1.65 (8.52/18)^2 + .000001 < .5, sum i^-2 (i <= 15) < 1.65",
        v18 < .5 and sum(1 / i ** 2 for i in range(1, 16)) < 1.65, f"{v18:.5f}")
    chk("Q >= 10 (one multiple): .127 + w_10 + .000001 < .5", .127 + w(10) + 1e-6 < .5, f"{.127 + w(10):.3f}")
    chk("Q = 9 with error .095: .095 + w_9 + .000001 < .5", .095 + w(9) + 1e-6 < .5, f"{.095 + w(9):.3f}")
    chk("Q = 9 with error .127 is NOT excluded by this bound (so ends keep Q <= 9)", .127 + w(9) > .5)
    # |t| = 16, Q even
    s96 = math.sin(2 * PI * .29968)
    chk("sin(2 pi T/P) < .96 for .29968 < T/P < .3", max(math.sin(2 * PI * .29968), math.sin(2 * PI * .3)) < .96,
        f"{s96:.4f}")
    d16 = (.96 / (2 * 3.14 * .29968)) ** 2
    chk("first active D_T(2/P) <= (.96/(2*3.14*.29968))^2 < .265", d16 < .265, f"{d16:.5f}")
    worst16 = 0
    for Q in (2, 4, 6, 8, 10, 12, 14):
        tot = .127 + .000001
        for i in range(1, 15 // Q + 1):
            tot += w(i * Q) * (.265 if i == 1 else min(1, (8.52 / (16 * i)) ** 2))
        worst16 = max(worst16, tot)
    chk("|t| = 16, Q even: .127 + w_Q*.265 + sum_{i>=2} w_{iQ}(8.52/(16 i))^2 + .000001 < .5 (worst Q = 2)",
        worst16 < .5, f"{worst16:.5f}")
    d8 = (.81 / (3.14 * .29968)) ** 2
    chk("sin(.3 pi) < .81", math.sin(.3 * PI) < .81)
    v8 = .127 + .501 * d8 + .000001
    chk("Q = 8, |t| = 8: .127 + .501 (.81/(3.14*.29968))^2 + .000001 < .5  (tightest of the (7) chain)", v8 < .5,
        f"{v8:.5f}, margin {.5 - v8:.5f}")
    # end_Qodd (EB 2.1), Q odd <= 9, |t| <= 17
    c0 = b / m
    ok = True
    for Q in (1, 3, 5, 7, 9):
        for e in (1, 2):
            e2 = e + 16
            ok &= Q * e2 <= 162
            ok &= 17 * (4 * Q * (e + 8) - 8 * c0) / P < .5
            ok &= (4 * Q * (e + 8) - 8 * c0) > c0 * e2
    chk("EB 2.1: Q e' <= 162, |t|(4Q(e+8) - 8c0)/P < 1/2, 4Q(e+8) - 8c0 > c0 e' for Q odd <= 9, e = 1, 2", ok)
    # even_end_list: the table from Q y^3 = t (mod 8), gcd(Q, t) = gcd(Q, 8), |t| <= 17, |t| != 16
    odd_rows = {2: (2, 6, 10, 14), 4: (4, 12), 6: (2, 10, 14)}
    ok = True
    for Q in (2, 4, 6):
        go = tuple(sorted({abs(t) for t in range(-17, 18) if t and abs(t) != 16 and math.gcd(Q, abs(t)) ==
                           math.gcd(Q, 8) and any((Q * y ** 3 - t) % 8 == 0 for y in (1, 3, 5, 7))}))
        ge = tuple(sorted({abs(t) for t in range(-17, 18) if t and abs(t) != 16 and math.gcd(Q, abs(t)) ==
                           math.gcd(Q, 8) and any((Q * y ** 3 - t) % 8 == 0 for y in (0, 2, 4, 6))}))
        ok &= go == odd_rows[Q] and ge == (8,)
    chk("EndList = the table of EB 2.2, from E2's conclusion with Q in {2, 4, 6} (E3 removes odd Q, E2 removes 8)", ok)
    # top_ends8: wallW with d = 8, q = Q, tau = 8t, zeta = 8h
    worst = max(6 * 8 * t * Q * 64 for Q in (2, 4, 6) for t in (2, 4, 6, 8, 10, 12, 14))
    chk("wallW's size condition 6|tau| q d^2 <= m with q = Q <= 6, tau = 8t, |t| <= 14, d = 8; 4 <= q d",
        worst <= 8 * P0, f"largest {worst} <= {8 * P0}")
    chk("P + 4qd + 6 <= P + 198 <= Etop P = P + 1030", 4 * 6 * 8 + 6 == 198)


def rel_classes(P):
    """Direct test of the frozen E2 `rel_of_ineq` (floating, actual weights 2F(jP/b), actual D_T at T = T8 P)."""
    print(f"S4b. direct test of rel_of_ineq over all classes Q <= 15, |t| <= 60, P = {P}")
    m, b, T = consts(P)
    W2 = [2 * Fmin(j * P / b) for j in range(0, 16)]
    chk("2F(jP/b) <= w_j for j = 1..15 at this P (W1 wtab_bound)", all(W2[j] <= w(j) for j in range(1, 16)),
        "smallest w_j - 2F: " + f"{min(w(j) - W2[j] for j in range(1, 16)):.6f}")

    def S(Z):
        tot = 0.0
        for j in range(1, 16):
            r = (j * Z) % m
            tot += W2[j] * DT(T, r / m)
        return tot

    def allowed(Z, qmax):
        for Q in range(1, qmax + 1):
            if Q == 8:
                continue
            for t in range(-17, 18):
                if t == 0 or (Q % 2 == 0 and abs(t) == 16):
                    continue
                if (Q * Z - t) % m == 0:
                    h = (Q * Z - t) // m
                    if math.gcd(h, Q) == 1:
                        return True
        return False

    n = 0
    viol = []
    best_bad = {127: (0, None), 95: (0, None)}
    least_good = (9, None)
    for Q in range(1, 16):
        for t in range(-60, 61):
            if t == 0:
                continue
            for h in range(Q):
                if math.gcd(h, Q) != 1 and not (Q == 1 and h == 0):
                    continue
                if (m * h + t) % Q:
                    continue
                Z = (m * h + t) // Q
                if Z % P == 0:
                    continue
                n += 1
                s = S(Z)
                for err, qmax in ((127, 9), (95, 7)):
                    ok = allowed(Z, qmax)
                    if not ok and s > best_bad[err][0]:
                        best_bad[err] = (s, (Q, h, t))
                    if not ok and err / 1000 + s >= .5:
                        viol.append((err, Q, h, t, s))
                if allowed(Z, 9) and s < least_good[0] and abs(t) <= 2 and Q <= 6:
                    least_good = (s, (Q, h, t))
    chk(f"{n} classes Z = (8Ph + t)/Q: none outside the conclusion of rel_of_ineq satisfies (7)", not viol,
        f"violations {viol[:3]}")
    for err in (127, 95):
        s, cls = best_bad[err]
        print(f"     error .{err:03d}: largest sum among classes OUTSIDE the conclusion: {s:.5f} at (Q, h, t) = {cls}; "
              f"needed < {.5 - err / 1000:.3f}; margin {.5 - err / 1000 - s:.5f}")
    rng = random.Random(5)
    big = max(S(rng.randrange(1, m)) for _ in range(20000))
    print(f"     20,000 random Z: largest sum {big:.2e} (generic Z is far from (7))")


def s5_middle(P):
    print(f"S5. M3 mid_ineq (EB 2, XII8 Theorem 2 with G = 8, M = P), P = {P}")
    m, b, T = consts(P)
    L = Lw(b)
    B = cdiv(L, 2)
    T2 = (B - 3) // 2
    e_mid = math.sqrt(P) / T * (2 * b / T2) + 8 / b ** 3
    chk("middle error sqrt(P)/T1 * 2b/T2 + 8/b^3 < .095  (T1 = T8 P, T2 = (B-3)//2 on the longer end)",
        e_mid < .095, f"{e_mid:.6f}, margin {.095 - e_mid:.6f}")
    chk("X1 = 8 Z1, X7 = 8 Z7 for a = 2A, c = 2C (so m | X  <=>  P | Z, and r = P at P not| h, r = 1 at h = jP)",
        all(3 * (2 * A) * (2 * C) ** 2 - 2 * (2 * C) ** 3 == 8 * (3 * A * C * C - 2 * C ** 3) and
            3 * (2 * A) ** 2 * (2 * C) - 2 * (2 * A) ** 3 == 8 * (3 * A * A * C - 2 * A ** 3)
            for A in range(1, 12) for C in range(1, 12)))
    # at h = jP: h beta/m with beta = -X/m + 8 c1 is -jZ/(8P) + j c1: D_T is even and 1-periodic
    chk("jP(-8Z/m + 8c1)/m = -jZ/(8P) + j c1", all(Fr(j * P * (Fr(-8 * Z, m) + 8 * c1), m) == Fr(-j * Z, 8 * P) + j * c1
                                                  for j in (1, 7, 15) for Z in (3, -11) for c1 in (0, 5)))


def s6_alg():
    print("S6. A1 pair_alg (EB 2.3): the size bound")
    a3s = sorted({Fr(3 * s * t, Q) for Q, ts in {2: (2, 6, 10, 14, 8), 4: (4, 12, 8), 6: (2, 10, 14, 8)}.items()
                  for t in ts for s in (1, -1)})
    assert all(x.denominator == 1 for x in a3s)
    mx1 = mx2 = 0
    for a3 in map(int, a3s):
        for g3 in map(int, a3s):
            for d in range(1, 8):
                for f in range(1, 8):
                    for tz in (-17, 17):
                        for tw in (-17, 17):
                            X = 3 * tz + 2 * d * a3
                            Y = 3 * tw + 2 * f * g3
                            mx1 = max(mx1, abs(X * Y - 9 * d * f * a3 * g3))
                            mx2 = max(mx2, abs(f * X * X - 3 * d * d * a3 * Y))
    chk("|9df(UV - 9 alpha gamma)|, |9d^2f(U^2 - 3 alpha V)| < 2,000,000 <= P (MidRel: d, f <= 7, |t| <= 17)",
        max(mx1, mx2) < 2000000, f"{mx1}, {mx2}; margin {(2000000 - max(mx1, mx2)) / 20000:.2f} %")
    chk("P not| A from EndRel: 0 < |t| <= 14 < P", True)


def s7_count(P):
    print(f"S7. C4 count_hit (EB 3, 4, 5; rows (2, 6) and (2, 2)), P = {P}")
    N = 2 * P
    sq = math.sqrt(P)
    E = E8(P)
    rows = {6: dict(H=4 * ((4 * P // 100) // 4), J=55, V=55, pert=False),
            2: dict(H=4 * ((375 * P // 10000) // 4), J=700, V=700, pert=True)}
    chk("row (2, 6): |nu| <= 54, |r| <= 55: 54^3 + 9*55^3 < P", 54 ** 3 + 9 * 55 ** 3 < P0, f"{54 ** 3 + 9 * 55 ** 3}")
    chk("row (2, 2): 0 < nu^2 + nu r + r^2 <= 3*700^2 < P", 3 * 700 ** 2 < P0, f"{3 * 700 ** 2}")
    chk("overlap9's 1000 J <= 2P, 1000 V <= 2P", 1000 * 700 <= 2 * P0)
    res = {}
    for v0, rw in rows.items():
        H, J, V, pert = rw["H"], rw["J"], rw["V"], rw["pert"]
        kap, kap1 = (Fr(7, 8), Fr(849, 1000)) if pert else (Fr(1), Fr(1))
        ok_h = H % 4 == 0 and H <= P and (not pert or 9 * H <= 2 * P)
        worst_ratio, worst_room, worst_sq, worst_cube = 1e9, 1e18, 1e18, 1e18
        arg = None
        Ecs = sorted(set([E, E + 1, cdiv(4 * P, 5) - 1, cdiv(4 * P, 5), cdiv(4 * P, 5) + 1, Etop(P) - 1] +
                         [E + i * (Etop(P) - E) // 4000 for i in range(4001)]))
        for Ec in Ecs:
            dP = Fr(min(5 * Ec, 4 * P), 5)                 # the text's dP = min(cube run, .8P)
            Es = cdiv(8 * P - min(5 * Ec, 4 * P), 5)       # the SHORTEST square window allowed by hlen
            S = (Fr(7998, 10000) * P - dP / 2).__floor__()
            if v0 == 6:
                R = 41 * P // 100
            else:
                R = (dP / 2 - Fr(1501, 10000) * P).__floor__()
            # square room: 2S - 1 addresses among Es - 4
            worst_sq = min(worst_sq, (Es - 4) - (2 * S - 1))
            # cube room: k0 +- 2(H-1) inside an interval of real length >= Ec - 7
            half = (dP - 7 - 4 * H) / 2
            worst_cube = min(worst_cube, half)
            D = Fr(v0 * H, P)
            d0 = max(Fr(0), 1 - Fr(v0, 2 * P) * half) + Fr(v0, P)
            span = max(2 * D, d0 + D)
            room = N * (1 - span) - 8 - (2 * R - 1)
            worst_room = min(worst_room, room)
            Mlb = R / N - N ** 2 / (3.14 ** 2 * S ** 2 * V ** 2) - N ** 2 / (3.14 ** 2 * R * S * J ** 2)
            ratio = float(kap) * H * S * Mlb / (N * sq * float(kap1))
            if ratio < worst_ratio:
                worst_ratio, arg = ratio, (Ec, Es, S, R, float(d0), float(span), Mlb)
            if not (S <= P and R <= P and R >= 1 and S >= 1 and d0 + D <= 2):
                ok_h = False
        Ec, Es, S, R, d0, span, Mlb = arg
        chk(f"row (2, {v0}): H = {H} (4 | H, H <= P{', 9H <= 2P' if pert else ''}), S, R <= P, |d_n| <= 2", ok_h)
        chk(f"row (2, {v0}): square room (Es-4) - (2S-1) >= 0 for the shortest square window", worst_sq >= 0,
            f"smallest {worst_sq}")
        chk(f"row (2, {v0}): cube room (dP - 7 - 4H)/2 > 2", worst_cube > 2, f"smallest {float(worst_cube):.1f}")
        chk(f"row (2, {v0}): the arc [sigma - N d- + 4, sigma + N - N d+ - 4] holds 2R - 1 integers", worst_room >= 0,
            f"smallest slack {float(worst_room):.1f} residues")
        chk(f"row (2, {v0}): hit: kappa H S M/(N sqrt(P)) > kappa' with M from overlap9 (J = V = {J})",
            worst_ratio > 1,
            f"smallest ratio {worst_ratio:.5f} at Ec = {Ec} (Es = {Es}, S = {S}, R = {R}, |d0| <= {d0:.5f}, span "
            f"{span:.5f}, M >= {Mlb:.5f}); {len(Ecs)} values of Ec in [E8, Etop)")
        res[v0] = worst_ratio
    # the text's own numbers
    chk("text (2, 6): span <= .582, M > .20, .03999*.399*.20*1414/2 > 1", .03999 * .399 * .20 * 1414 / 2 > 1,
        f"{.03999 * .399 * .20 * 1414 / 2:.4f}")
    lo = min((.79979 - d / 2) * (d / 2 - .15011) for d in (.5994, .8))
    chk("text (2, 2): (S/P)(R/P) > .0747, .03749(.0747/2 - .0001)1414/2 > .849/.875",
        lo > .0747 and .03749 * (.0747 / 2 - .0001) * 1414 / 2 > .849 / .875,
        f"{lo:.6f}; {.03749 * (.0747 / 2 - .0001) * 1414 / 2:.5f} > {.849 / .875:.5f}")
    chk("perturbed weight: mass H^2 - (H/2)^2/2 = (7/8) H^2; majorant 3/2 + C(16,8)/4^8 < 1.698 = 2*.849",
        Fr(1) - Fr(1, 8) == Fr(7, 8) and 1.5 + math.comb(16, 8) / 4 ** 8 < 1.698,
        f"{1.5 + math.comb(16, 8) / 4 ** 8:.6f}")
    return res


def s7b_k0(P, trials=40):
    """The choice of k0 (EB 4): min over k0 in the inset cube interval and C0 of |d0| against the text's bound."""
    print(f"S7b. the choice of k0, C0 (EB 4): simulated, P = {P}")
    rng = random.Random(7)
    N = 2 * P
    worst = -1e9
    for _ in range(trials):
        v0 = rng.choice((2, -2, 6, -6))
        H = 4 * ((4 * P // 100) // 4) if abs(v0) == 6 else 4 * ((375 * P // 10000) // 4)
        Ec = rng.choice((E8(P), E8(P) + rng.randrange(0, 4 * P // 10), cdiv(4 * P, 5), Etop(P) - 1))
        dP = Fr(min(5 * Ec, 4 * P), 5)
        high = rng.random() < .5
        lo, hi = (2, Ec - 5) if high else (-Ec, -1)
        h = 2 * rng.randrange(-10 ** 9, 10 ** 9) + 1
        Y2 = 4 * P * h + v0                     # 2Y; only Y/P matters: Y k0/P = 2 h k0 + v0 k0/(2P)
        rho = rng.randrange(4)
        sig = rng.randrange(1, N)
        const = Fr(Y2, 16 * P * P) - rho - 1 + Fr(sig, N)
        const = const - 4 * round(const / 4)      # C0 is free: only const modulo 4 matters
        half = (dP - 7 - 4 * H) / 2
        bound = max(Fr(0), 1 - Fr(abs(v0), 2 * P) * half) + Fr(abs(v0), P)
        # search k0 in [lo + 2H, hi - 2H]: d0 = 2 h k0 + v0 k0/(2P) + const - 4 C0, centred modulo 4
        best = None
        a, bb = lo + 2 * H, hi - 2 * H
        # the drift is monotone in k0: solve for the real k0 of each parity target, then scan a few integers near it
        cands = set()
        for par in (0, 1):
            base = 2 * (h % 2) * par            # 2 h k0 mod 4 for k0 of parity par (h odd: 0 or 2)
            for lift in range(-3, 4):
                # want v0 k0/(2P) + const + base = 4 lift
                k_real = (4 * lift - const - base) * 2 * P / v0
                for dk in range(-3, 4):
                    k = int(k_real) + dk
                    if k % 2 == par:
                        cands.add(min(max(k, a), bb))
            cands.update((a, a + 1, bb, bb - 1))
        for k0 in cands:
            if not (a <= k0 <= bb):
                continue
            d0 = 2 * h * k0 + Fr(v0 * k0, 2 * P) + const
            d0 = d0 - 4 * round(d0 / 4)
            if best is None or abs(d0) < best:
                best = abs(d0)
        worst = max(worst, float(best - bound))
    chk(f"{trials} random instances (both ends, both rows): min |d0| <= max(0, 1 - |v0|(dP-7-4H)/(4P)) + |v0|/P",
        worst <= 1e-12, f"largest (found - bound) = {worst:.3e}")


def s8_special(P):
    print(f"S8. C5 special_digits (EB 5 last paragraph, E8 3.4), P = {P}")
    sq = math.isqrt(P)
    chk("(6 + 4 sqrt(P))/P < .003", (6 + 4 * math.sqrt(P)) / P < .003, f"{(6 + 4 * math.sqrt(P)) / P:.5f}")
    chk("steps 32 sqrt(P) + 58 < .023P < .04P - 1 (the target's length)",
        32 * math.sqrt(P) + 58 < .023 * P < .04 * P - 1, f"{32 * math.sqrt(P) + 58:.0f} < {.023 * P:.0f}")
    chk("sweep: sum_{i <= sqrt(P)} (32 i + 24) > 2P", sum(32 * i + 24 for i in range(sq + 1)) > 2 * P)
    chk("positions: .59P <= E8 P - 3, cube indices 4 + 4 sqrt(P) <= E8 P - 5",
        Fr(59, 100) * P <= E8(P) - 3 and 4 + 4 * sq <= E8(P) - 5)
    ok = True
    for (shift, plo, phi, eps) in ((.75, .54, .59, 1), (.25, .54, .59, -1), (.75, .10, .14, -1), (.25, .10, .14, 1)):
        a, bb = (shift + plo / 2) % 1, (shift + phi / 2) % 1
        lo_t, hi_t = (.019, .4) if eps == 1 else (.519, .9)
        ok &= lo_t + 4 / P <= a <= bb <= hi_t - 4 / P
        ok &= .01 <= a + eps / 2 - .003 and bb + eps / 2 + .003 <= .99 if eps == 1 else \
            (.01 <= a - .5 - .003 and bb - .5 + .003 <= .99)
    chk("normalised residues .75 + p/(2P) (low), .25 + p/(2P) (high) in [.019, .4] (eps = 1) or [.519, .9] (eps = -1); "
        "adding d_n = eps/2 +- .003 stays in [.01, .99]", ok)


def s9_wtab():
    print("S9. W1 wtab_bound: 2F(jP/b) <= w_j for P >= 2,000,000 (2F decreasing, jP/b < j/8)")
    worst = 1
    for P in (P0, 10 ** 7, 10 ** 9, 10 ** 12):
        b = 8 * P + 1
        for j in range(1, 16):
            worst = min(worst, w(j) - 2 * Fmin(j * P / b))
    lim = min(w(j) - 2 * Fmin(j / 8) for j in range(1, 16))
    chk("w_j - 2F(jP/b) > 0 at P = 2*10^6, 10^7, 10^9, 10^12; w_j - 2F(j/8) > 0 (the limit); 1-Lipschitz gives "
        "2F(jP/b) <= 2F(j/8) + j/(8b)", worst > 0 and lim > 0 and all(
            w(j) - 2 * Fmin(j / 8) - j / (8 * (8 * P0 + 1)) > 0 for j in range(1, 16)),
        f"smallest margin {worst:.6f}; at the limit {lim:.6f}; after the Lipschitz allowance "
        f"{min(w(j) - 2 * Fmin(j / 8) - j / (8 * (8 * P0 + 1)) for j in range(1, 16)):.6f}")


if __name__ == "__main__":
    s0_lengths()
    for P in (P0, 2000003):
        s1_odd_class(P)
    w2 = s2_caseI(P0)
    s3_caseII(P0)
    s4_ends(P0)
    for P in (2000003, 2000029, 10000019):
        rel_classes(P)
    s5_middle(P0)
    s6_alg()
    r1 = s7_count(P0)
    r2 = s7_count(2000003)
    r3 = s7_count(50000017)
    s7b_k0(2000003)
    s8_special(P0)
    s9_wtab()
    print()
    if FAIL:
        print("consumer_check: FAILED:", FAIL)
        raise SystemExit(1)
    print("consumer_check: every chain closes from the frozen statements.")
    print(f"tightest margins: .357 + 7.508*.019 = .499652 < .5 (O1); Q = 8, |t| = 8: .49823 < .5 (E2); case I rows: "
          f"largest total {w2:.5f} < .245 (O2); count row (2, 2): ratio {min(r1[2], r2[2]):.5f} > 1, row (2, 6): "
          f"{min(r1[6], r2[6]):.4f} > 1 (C4); size bound of 2.3: 1,898,190 < 2,000,000 (A1)")
