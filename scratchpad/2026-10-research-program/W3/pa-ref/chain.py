#!/usr/bin/env python3
# Referee's recomputation of the exponent and constant chains of W3/P4-TBA.md.
# Part A: Lemma AC / AC' in exact integer arithmetic (constants written 2^a * delta^(-e)).
# Part B: the gap G1 and the powers of b.
# Part C: the parameters of section 4.1, the size conditions (S4), the bound of Theorem U4 in units of
#         eps = b^(-delta/2), for prime b and under the two omega(b) conditions; thresholds by scanning log2 b.
# Part D: (S5), the constants of section 5.3 and Proposition 5.1.
# Real arithmetic: decimal with 90 digits (b is far outside the float range).
import sys
from decimal import Decimal as D, getcontext, ROUND_CEILING, ROUND_FLOOR
getcontext().prec = 90
getcontext().Emax = 10**17
getcontext().Emin = -10**17

def out(*a):
    print(*a)

# ---------------------------------------------------------------- Part A
def partA():
    out("== Part A: Lemma AC, constants as (a, e) meaning 2^a * delta^(-e)")
    IT3 = (31, 10, 74, 26)   # (a, e, c, f) for d = 3, from WeylTop.expo_table
    IT2 = (6, 2, 16, 6)
    a3, e3, c3, f3 = IT3
    a2, e2, c2, f2 = IT2
    # Remark (M) needs f >= d
    out("Remark (M): f2 >= 2:", f2 >= 2, " f3 >= 3:", f3 >= 3)
    tau3 = (c3, f3)                     # |theta3| <= tau3 X^-3
    # pieces N <= 8 tau3 + 1 <= 9 tau3 ; delta2 = delta/(2N) >= delta/(18 tau3)
    # 18 <= 2^5
    from math import ceil, log2
    k18 = ceil(log2(18))
    d2 = (-(k18 + tau3[0]), 1 + tau3[1])      # delta2 >= 2^d2[0] * delta^d2[1]
    out("delta2 >= 2^%d * delta^%d   (text: 2^-79 delta^27)" % d2)
    Qp = (a2 + e2 * (-d2[0]), e2 * d2[1])     # Q' <= 2^a2 delta2^-e2
    out("Q' <= 2^%d delta^-%d          (text: 2^164 delta^-54)" % Qp)
    # ||Q' gamma2'|| <= 2^c2 delta2^-f2 Y^-2, Y >= X/(2 Q3):  times (2 Q3)^2 = 2^2 * (2^a3 delta^-e3)^2
    B2 = (c2 + f2 * (-d2[0]) + 2 + 2 * a3, f2 * d2[1] + 2 * e3)
    out("B2 = 2^%d delta^-%d          (text: 2^554 delta^-182)" % B2)
    B0 = (Qp[0] + 2 * a3, Qp[1] + 2 * e3)
    out("B0 = 2^%d delta^-%d           (text: 2^226 delta^-74)" % B0)
    B3 = (Qp[0] + a3 + tau3[0], Qp[1] + e3 + tau3[1])
    out("B3 = 2^%d delta^-%d           (text: 2^269 delta^-90)" % B3)
    # stage 3: N <= 8(B2 + B3) + 1 ; claim <= 2^558 delta^-182
    N3 = (558, 182)
    okN = (8 * (2**B2[0] + 2**B3[0]) + 1 <= 2**N3[0]) and B2[1] <= N3[1] and B3[1] <= N3[1]
    # tightest power of two at delta = 1
    tight = (8 * (2**B2[0] + 2**B3[0]) + 1 - 1).bit_length()
    out("N(stage 3) <= 2^558 delta^-182:", okN, "  (least power of two at delta=1: 2^%d)" % tight)
    B1 = (1 + B0[0] + N3[0], B0[1] + N3[1] + 1)
    out("B1 = 2^%d delta^-%d          (text: 2^785 delta^-257)" % B1)
    # trivial cases of the proof
    out("Stage 1 trivial cases: 2^62 delta^-20 <= 2 B2:", 2 * a3 <= 1 + B2[0] and 2 * e3 <= B2[1],
        "; 2^31 delta^-10 <= 2 B1:", a3 <= 1 + B1[0] and e3 <= B1[1], "; tau3 <= B3:", tau3[0] <= B3[0] and tau3[1] <= B3[1])
    out("Stage 3 trivial case: B0 <= 2 B1:", B0[0] <= 1 + B1[0] and B0[1] <= B1[1])
    # AC': B' = 2^786 delta^-257 >= B1 + 2 B2 + 9 B3 (delta <= 1, exponents of 1/delta at most 257)
    okBp = (2**B1[0] + 2 * 2**B2[0] + 9 * 2**B3[0] <= 2**786) and max(B1[1], B2[1], B3[1]) <= 257
    out("B' = 2^786 delta^-257 >= B1 + 2B2 + 9B3:", okBp)
    out("f_i >= i for AC': ", B3[1] >= 3, B2[1] >= 2, B1[1] >= 1)
    # in powers of b >= 2^100
    out("b >= 2^100: B0 <= b^(74d+%d) (text 3); B' <= b^(257d+%d) (text 8)" % (-(-B0[0] // 100), -(-786 // 100)))
    return B0, B1, B2, B3

# ---------------------------------------------------------------- helpers
def ceil_(x):
    return x.to_integral_value(rounding=ROUND_CEILING)
def floor_(x):
    return x.to_integral_value(rounding=ROUND_FLOOR)
def log1p_(x):
    if abs(x) < D("1e-25"):
        return x - x * x / 2 + x * x * x / 3
    return (1 + x).ln()
def expm1_(z):
    if abs(z) < D("1e-25"):
        return z + z * z / 2 + z * z * z / 6
    return z.exp() - 1
LN2 = D(2).ln()
E2 = D(2).exp()

def params(delta, B, q):
    """delta, q Decimals; b = 2^B (B Decimal). Returns dict of all parameters of section 4.1."""
    P = {}
    b = D(2) ** B
    lnb = B * LN2
    eps = (-(delta / 2) * lnb).exp()
    Rb = ceil_(q / eps)
    Kp = ceil_(max(E2 * q, q + (6 / eps).ln()))
    j = q + Kp
    rho = 3 * q + ceil_(2 * q / lnb) + 9
    sigma = ceil_(q / lnb) + 6
    rho2 = 2 * q + ceil_(q / lnb) + 9
    kmax = ceil_((q + 5 * lnb) / (delta * lnb)) + 1
    d = 3 * j + rho
    kQ = 74 * d + 3
    kB = 257 * d + 8
    WQ = 4 * j + rho + 2 * kQ + sigma + 3
    ell = floor_(B)
    lam = 4 * (WQ * (ell + 1) + j + 4)
    G1 = 74 * d + 2 * rho2 + 6
    k0 = kB + G1
    kap_kmax = kB + G1 + kmax * (G1 + 1)
    om0 = kB
    nu0 = 2 * om0 + 3
    gam = 2 * (G1 + 1)
    L = floor_((b + 3) / 5)
    m = L - 1
    x = (q / b).sqrt()
    betas = 2 * (Rb + 1) * lam + 2 * kap_kmax + 9
    mus = 1 - q * (betas + q) / b - q * q / b
    P.update(b=b, lnb=lnb, eps=eps, Rb=Rb, Kp=Kp, j=j, rho=rho, sigma=sigma, rho2=rho2, kmax=kmax, d=d, kQ=kQ, kB=kB,
             WQ=WQ, lam=lam, G1=G1, k0=k0, kap_kmax=kap_kmax, om0=om0, nu0=nu0, gam=gam, L=L, m=m, x=x,
             betas=betas, mus=mus, q=q, delta=delta, B=B)
    return P

def S4(P):
    b, q, lnb = P["b"], P["q"], P["lnb"]
    c = {}
    c["i"] = (P["B"] >= 100) and (q >= 1) and (q <= (((D(1) / 3) - P["delta"]) * lnb).exp() * (1 + D("1e-60")))
    c["ii"] = 4 + D("1.3") * (1 + 2 * P["rho2"]) * lnb <= b
    c["iii"] = (2 * P["Rb"] + 1) * P["lam"] + P["kap_kmax"] <= P["m"]
    c["iv"] = P["kap_kmax"] + P["rho2"] + 5 <= P["L"] / 3
    c["v"] = P["betas"] + q <= b / 4
    c["vi"] = (P["gam"] * P["x"] <= (-P["delta"] * lnb).exp()) and (P["nu0"] * P["x"] <= 1)
    c["vii"] = 16 * P["kmax"] <= b
    return c

def bound_U4(P, composite):
    """Theorem U4's right side divided by P_b(1_J), minus 1, in units of eps.  Returns (value, parts)."""
    b, q, lnb, eps, x = P["b"], P["q"], P["lnb"], P["eps"], P["x"]
    mus = P["mus"]
    if mus <= 0:
        return None, {"mus": mus}
    calK = (1 + eps / (3 * mus)) * (2 * q * P["betas"] / b).exp()
    F = (2 * q * (P["betas"] + q) / b).exp()
    y = expm1_(P["gam"] * log1p_(x))
    if y >= 1:
        return None, {"y": y}
    b16 = (lnb / 6).exp()
    # #I_b >= (b^(1/3)-1) b^(L-1) - 1: q/#I_b is far below every other term; bound it by b^(-10)
    tiny = b ** (-10)
    l2 = D("1.01") * q.sqrt() / (b16 - 1) + tiny
    l3 = D("1.01") * (q.ln() / 3).exp() / (b16 - 1) + tiny
    pw = (P["nu0"] * log1p_(x)).exp()
    T0 = l2 + 2 * l3 + D("4.04") * expm1_(P["nu0"] * log1p_(x)) + D("4.04") * pw * y / (1 - y)
    if composite:
        # worst case of the two conditions: 6^omega = b^(delta/2), 14*3^omega = b^delta ; 4^omega <= 6^omega
        six = (P["delta"] / 2 * lnb).exp()
        SB = q * ((six * b.sqrt() + six * (2 * lnb / 3).exp()) / b + 2 * P["Rb"] * P["lam"] / b
                  + (P["delta"] * lnb).exp() / b.sqrt())
    else:
        SB = 6 * P["Rb"] * P["lam"] * q / b          # pi <= 3/b at each of the 2 R_b lam positions (Lemma LOW (v))
    cNq = (q * log1p_(b ** (-P["rho2"]))).exp()
    # everything small is kept small (eps can be far below 10^-90)
    a_ = eps / (3 * mus)
    lnK = log1p_(a_) + 2 * q * P["betas"] / b
    s_ = F * (1 + b ** (-(P["L"] / 4))) * SB + F * cNq * T0
    u_ = q / P["Rb"]
    # b^-4 e^-q / P_b <= 2 b^-4  (Lemma W (c), needs 2 q^2 <= b/2)
    lnrhs = lnK + log1p_(s_ + 2 * b ** (-4) * (-lnK).exp()) - log1p_(-u_)
    rhs_minus1 = expm1_(lnrhs)
    parts = dict(K_minus1_over_eps=expm1_(lnK) / eps, FSB_over_eps=F * SB / eps, FT0_over_eps=F * cNq * T0 / eps,
                 l2_over_eps=l2 / eps, xterms_over_eps=(T0 - l2 - 2 * l3) / eps, q_over_Rb_over_eps=u_ / eps,
                 KFP=calK * F, T0=T0, calK=calK, F=F, cNq=cNq)
    return rhs_minus1 / eps, parts

def f(x, n=4):
    try:
        return ("%." + str(n) + "g") % float(x)
    except Exception:
        return str(x)

def lg(x):
    # log2 of a positive Decimal as float
    return float(x.ln() / LN2)

def partC():
    out("\n== Part C: parameters, (S4), Theorem U4's bound")
    # size claims of 4.4 at a sample
    for delta, B in ((D("0.1"), D(2000)), (D("0.05"), D(6000)), (D("0.25"), D(1000))):
        lnb = B * LN2
        q = floor_((((D(1) / 3) - delta) * lnb).exp())
        P = params(delta, B, q)
        out("delta=%s log2 b=%s  log2 q=%.1f" % (delta, B, lg(q)))
        out("   K'/(7.39q+(d/2)ln b+3)=%s  d/(28.3q+1.5 delta ln b+20)=%s  G1/(2100q+111 delta ln b+1600)=%s" % (
            f(P["Kp"] / (D("7.39") * q + delta / 2 * lnb + 3), 6), f(P["d"] / (D("28.3") * q + D("1.5") * delta * lnb + 20), 6),
            f(P["G1"] / (2100 * q + 111 * delta * lnb + 1600), 6)))
        out("   d/q=%s kappa_B/q=%s G1/q=%s gamma/q=%s kappa_0/q=%s nu0/q=%s lambda/(q log2 b)=%s W_Q/q=%s" % (
            f(P["d"] / q, 6), f(P["kB"] / q, 6), f(P["G1"] / q, 6), f(P["gam"] / q, 6), f(P["k0"] / q, 6), f(P["nu0"] / q, 6),
            f(P["lam"] / (q * B), 6), f(P["WQ"] / q, 6)))
        out("   kmax/(q/(delta ln b))=%s  log2 kappa_kmax=%.1f log2(R_b lam)=%.1f log2 beta*=%.1f (log2 b=%s)" % (
            f(P["kmax"] / (q / (delta * lnb)), 6), lg(P["kap_kmax"]), lg(P["Rb"] * P["lam"]), lg(P["betas"]), B))

    def qgrid(delta, B):
        lnb = B * LN2
        top = (((D(1) / 3) - delta) * lnb).exp()
        qs = [D(1), D(2), D(3), D(5), D(10), D(100)]
        k = 1
        while True:
            v = (lnb * ((D(1) / 3) - delta) * D(k) / 12).exp()
            if k > 12:
                break
            qs.append(floor_(v) if v >= 1 else D(1))
            k += 1
        qs = sorted(set(z for z in qs if 1 <= z <= top))
        qs.append(floor_(top))
        return sorted(set(qs))

    def ok_at(delta, B, composite, target=D(7), verbose=False):
        worst = None
        for q in qgrid(delta, B):
            P = params(delta, B, q)
            c = S4(P)
            v, parts = bound_U4(P, composite)
            good = all(c.values()) and v is not None and v <= target and parts["KFP"] <= 2
            if verbose:
                out("    log2 q=%7.2f S4=%s  (ratio-1)/eps=%s  mu*=%s" % (lg(q), "".join("1" if c[k] else "0" for k in ("i", "ii", "iii", "iv", "v", "vi", "vii")),
                                                                   f(v) if v is not None else "n/a", f(P["mus"])))
            if not good:
                return False, (q, c, v)
            if worst is None or v > worst:
                worst = v
        return True, worst

    out("\nThresholds (smallest log2 b on the scan grid from which (S4) holds for every q on a grid of [1, b^(1/3-delta)]")
    out("and Theorem U4's bound is <= 1 + 7 eps;  'prime': pi <= 3/b;  'composite': the two omega conditions at equality)")
    for delta in (D("0.30"), D("0.25"), D("0.2"), D("0.1"), D("0.05"), D("0.02"), D("0.01")):
        for composite in (False, True):
            # scan upward geometrically, then bisect
            B = D(100)
            lo = None
            while B < D(10) ** 9:
                ok, w = ok_at(delta, B, composite)
                if ok:
                    break
                lo = B
                B = B * D("1.25")
            if lo is None:
                out("delta=%s %s: holds already at log2 b = 100" % (delta, "composite" if composite else "prime"))
                continue
            hi = B
            for _ in range(40):
                mid = (lo + hi) / 2
                ok, w = ok_at(delta, mid, composite)
                if ok:
                    hi = mid
                else:
                    lo = mid
                if hi - lo < hi * D("0.002"):
                    break
            ok, w = ok_at(delta, hi, composite)
            # is it monotone above?  test a few larger values
            mono = all(ok_at(delta, hi * D(t), composite)[0] for t in ("1.1", "1.5", "2", "4", "10"))
            out("delta=%s %-9s: threshold log2 b ~ %s  (delta*log2 b = %s, b^(delta/2) = 2^%s); worst (ratio-1)/eps there = %s; holds at 1.1x..10x: %s" % (
                delta, "composite" if composite else "prime", f(hi, 6), f(delta * hi, 5), f(delta * hi / 2, 5), f(w), mono))
            if delta in (D("0.1"),) and not composite:
                out("  detail at the threshold:")
                ok_at(delta, hi, composite, verbose=True)
                P = params(delta, hi, floor_((((D(1) / 3) - delta) * hi * LN2).exp()))
                v, parts = bound_U4(P, composite)
                out("  parts at top q: " + ", ".join("%s=%s" % (k, f(parts[k])) for k in parts))
    out("\nLimit values of the constant (prime and composite), far above the threshold:")
    for delta, B in ((D("0.1"), D(20000)), (D("0.2"), D(20000)), (D("0.05"), D(200000)), (D("0.30"), D(20000))):
        for composite in (False, True):
            best = None
            for q in qgrid(delta, B):
                P = params(delta, B, q)
                v, parts = bound_U4(P, composite)
                if best is None or (v is not None and v > best[0]):
                    best = (v, q, parts)
            v, q, parts = best
            out("delta=%s log2 b=%s %-9s: max over q-grid of (ratio-1)/eps = %s at log2 q=%.1f ; K part %s, S_B part %s, T0 part %s (l2 %s, x-terms %s), q/R_b %s" % (
                delta, B, "composite" if composite else "prime", f(v, 5), lg(q), f(parts["K_minus1_over_eps"]), f(parts["FSB_over_eps"]),
                f(parts["FT0_over_eps"]), f(parts["l2_over_eps"]), f(parts["xterms_over_eps"]), f(parts["q_over_Rb_over_eps"])))
    # a parameter set with (S4) true and mu* <= 0 ?
    out("\nSearch for (delta, b, q) with (S4)(i)-(vii) all true and mu* <= 0 (omitted hypothesis):")
    found = 0
    for Bexp in (D("1e12"), D("1e13"), D("1e14"), D("1e15"), D("1e16")):
        for t in (D("12.05"), D("12.1"), D("12.3"), D("12.6"), D("13"), D("14")):
            delta = 2 * t / Bexp          # b^(delta/2) = 2^t
            lnb = Bexp * LN2
            q = floor_((((D(1) / 3) - delta) * lnb).exp())
            P = params(delta, Bexp, q)
            c = S4(P)
            if all(c.values()) and P["mus"] <= 0:
                found += 1
                if found <= 4:
                    out("  log2 b=%s delta=%s (b^(delta/2)=2^%s) q=b^(1/3-delta): (S4) all true, mu* = %s, 2q beta*/b = %s" % (
                        Bexp, f(delta), t, f(P["mus"]), f(2 * q * P["betas"] / P["b"])))
    out("  found %d such parameter sets on this grid" % found)

def partD():
    out("\n== Part D: (S5), section 5.3, Proposition 5.1")
    for delta in (D("0.30"), D("0.2"), D("0.1"), D("0.05")):
        rs = ceil_(2 / delta) + 3
        dp = 3 * rs + 4
        r2p = 2 * rs + 4
        g0 = 2 * r2p + 3
        D0 = 257 * dp + 11
        D2 = D0 + rs * g0
        out("delta=%s: r*=%s d'=%s rho2'=%s g0=%s D0=%s D2=%s ; (delta/2)(r*-2)=%s >= 1+delta/2=%s: %s ; delta r* = %s >= 2: %s" % (
            delta, rs, dp, r2p, g0, D0, D2, f((delta / 2) * (rs - 2)), f(1 + delta / 2), (delta / 2) * (rs - 2) >= 1 + delta / 2,
            f(delta * rs), delta * rs >= 2))
        out("   error exponents: 2r*-rho2' = %s, 3r*-d' = %s (text: -4, -4)" % (2 * rs - r2p, 3 * rs - dp))
        # rho2' <= rho2 fails for small q
        bad = [int(q) for q in range(1, 200) if 2 * q + 1 + 9 < r2p]      # ceil(q/ln b) = 1 for q <= ln b
        out("   clause rho2' <= rho2 of (S5) FAILS for q = 1..%d (rho2 = 2q+10 there, rho2' = %s), for every b" % (max(bad) if bad else 0, r2p))
        # threshold for the remaining clauses of (S5) and for kappa_rec + 4 >= D2
        def s5(B):
            lnb = B * LN2
            top = floor_((((D(1) / 3) - delta) * lnb).exp())
            res = True
            worst = D(0)
            for q in (D(1), D(2), D(10), floor_(top.sqrt()), top):
                if q < 1 or q > top:
                    continue
                P = params(delta, B, q)
                c = S4(P)
                b = P["b"]
                ns = P["nu0"] + 1 + rs * P["gam"]
                x = P["x"]
                c1 = ns * x <= (-(delta / 2) * lnb).exp()
                c2 = ns * (D2 + 1) * q / b <= D("0.01")
                c3 = 16 * q * (ns + 2) <= b * b
                c4 = (4 + D("1.3") * (1 + 2 * r2p) * lnb <= b) and (P["kap_kmax"] + r2p + 5 <= P["L"] / 3)
                # level condition (c) of Lemma PL: e m - omega_kmax >= 74 d' + 2 rho2' + 7
                c5 = 2 * P["m"] - (P["kap_kmax"] - P["G1"]) >= 74 * dp + 2 * r2p + 7
                # Theta_1 deep enough: kappa_rec + 4 >= D2, kappa_rec = 26 d_rec + 1, d_rec = 3(j+1) + rho_rec
                rho_rec = ceil_((2 * q + (4 / P["eps"]).ln()) / lnb)
                krec = 26 * (3 * (P["j"] + 1) + rho_rec) + 1
                c6 = krec + 4 >= D2
                c7 = krec * 4 + 19 + 3 * (ceil_((q + 4 * lnb + 3) / lnb)) <= P["om0"]     # Theta_1 inside top_0
                # main-term sum of 5.3
                e1 = (ns * q / b).exp()
                e2 = (ns * (D2 + 1) * q / b).exp()
                rr = D2 * ns * q / b
                s2 = (D2 * q / b) / ((1 - rr) ** 2) if rr < 1 else D("Infinity")
                main = D("1.03") * 4 * e1 * (e2 + s2)
                y = expm1_(P["gam"] * log1p_(x))
                eb = P["eps"]
                large = D("1.01") * b.sqrt() ** -1 * (24 * (2 * (-delta * lnb).exp()) ** rs + 12 * rs * (-(delta / 2) * (rs - 2) * lnb).exp()) * b
                sig0 = main + large + 5 * b ** -3           # times 1/b
                v, parts = bound_U4(P, False)
                if v is None:
                    res = False
                    continue
                fin = parts["calK"] * parts["F"] * parts["cNq"] * sig0 / (1 - q / P["Rb"]) + 2 * b ** -3 / (1 - q / P["Rb"])
                worst = max(worst, fin)
                if not (all(c.values()) and c1 and c2 and c3 and c4 and c5 and c6 and c7 and sig0 <= D("4.4") and fin <= 5 + b ** -2):
                    res = False
            return res, worst
        B = D(100)
        lo = None
        while B < D(10) ** 12:
            ok, w = s5(B)
            if ok:
                break
            lo = B
            B *= D("1.25")
        hi = B
        if lo is not None:
            for _ in range(40):
                mid = (lo + hi) / 2
                if s5(mid)[0]:
                    hi = mid
                else:
                    lo = mid
                if hi - lo < hi * D("0.002"):
                    break
        ok, w = s5(hi)
        mono = all(s5(hi * D(t))[0] for t in ("1.1", "2", "10"))
        out("   (S5) with the clause repaired, Theta_1 deep (kappa_rec+4 >= D2) and inside top_0, Sigma_0 <= 4.4/b, final <= 5/b:")
        out("   threshold log2 b ~ %s (ln b = %s; delta^3 ln b = %s); b*Pr-bound there = %s; holds at 1.1x, 2x, 10x: %s" % (
            f(hi, 6), f(hi * LN2, 6), f(delta ** 3 * hi * LN2, 4), f(w, 5), mono))
    # the main-term constant of 5.3 at the limits allowed by (S5)
    e001 = D("0.01").exp()
    out("5.3 main term at the limits of (S5): 1.03*4*e^0.01*(e^0.01 + 0.01/(1-0.01)^2) = %s (text: <= 4.3); 5/0.9 = %s (text: < 6)" % (
        f(D("1.03") * 4 * e001 * (e001 + D("0.01") / D("0.99") ** 2), 6), f(D(5) / D("0.9"), 5)))
    out("Proposition 5.1: limit of [K F c T0 + 2 b^-4 + (q/R_b)(1+7 eps)]/eps = 1.01 + 1 = 2.01 (text: <= 3)")

if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "ABCD"
    if "A" in which:
        partA()
    if "B" in which:
        out("\n== Part B: G1")
        out("B0*Omega <= b^(74d+3) * (3r <= b) * (N = b^(1+2rho2)) * b^(omega+1): exponent = 74d + 3 + 1 + (1+2rho2) + (omega+1) = 74d + 2rho2 + omega + 6  -> G1 = 74d + 2rho2 + 6 (text agrees)")
    if "C" in which:
        partC()
    if "D" in which:
        partD()
