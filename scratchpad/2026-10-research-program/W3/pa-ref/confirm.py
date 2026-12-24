#!/usr/bin/env python3
# Referee, confirmation of the repairs of W3/P4-TBA.md: numerical check of the repaired hypotheses.
#  (1) For delta = 0.30, 0.2, 0.1, 0.05: the least log2 b (bisection, relative step 0.002) from which, for
#      q in {1, 2, 3, 10, floor(sqrt(top)), top} (top = floor(b^(1/3-delta))), all of these hold:
#      (S4)(i)-(vii) without the congruence, (viii) mu* >= eps/3, the five further clauses of the repaired (S5),
#      (B1), (B2), and K*F*P_b(1_J) <= 2 (through P_b(1_J) <= (1-q/b)^(b-q)).  This is "b6 on this test set".
#      Then the same at 1.1x, 2x, 10x that log2 b, the margins, and the condition that fails just below.
#      Also the least log2 b from which kappa_rec + 4 >= D2 as well (the extra condition of b_A).
#  (2) delta near 1/3: (S4)(i)-(viii) and the bound 1 + 7 eps of Corollary U4 for prime b.
# Arithmetic: the functions of chain.py (decimal, 90 digits).
import importlib.util, os, sys
sys.dont_write_bytecode = True
from decimal import Decimal as D
here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("chain", os.path.join(here, "chain.py"))
ch = importlib.util.module_from_spec(spec); spec.loader.exec_module(ch)
LN2 = ch.LN2
f = ch.f

def consts(delta):
    rs = ch.ceil_(2 / delta) + 3
    dp = 3 * rs + 4
    r2p = 2 * rs + 4
    g0 = 2 * r2p + 3
    D0 = 257 * dp + 11
    D2 = D0 + rs * g0
    return rs, dp, r2p, g0, D0, D2

def one(delta, B, q, K):
    rs, dp, r2p, g0, D0, D2 = K
    P = ch.params(delta, B, q)
    b, lnb, x, eps = P["b"], P["lnb"], P["x"], P["eps"]
    c = dict(("S4" + k, v) for k, v in ch.S4(P).items())
    c["S4viii"] = P["mus"] >= eps / 3
    v, parts = ch.bound_U4(P, False)
    m = {}
    if v is None:
        c["U4 defined"] = False
        return c, m, P
    ns = P["nu0"] + 1 + rs * P["gam"]
    c["S5a n*x<=b^(-delta/2)"] = ns * x <= eps
    c["S5b n*(D2+1)q/b<=0.01"] = ns * (D2 + 1) * q / b <= D("0.01")
    c["S5c 16q(n*+2)<=b^2"] = 16 * q * (ns + 2) <= b * b
    c["S5d (W) for rho2'"] = 4 + D("1.3") * (1 + 2 * r2p) * lnb <= b
    c["S5e (iv) for rho2'"] = P["kap_kmax"] + r2p + 5 <= P["L"] / 3
    b1 = D("1.01") * (24 * D(2) ** rs / b + 12 * rs * eps)          # (B1) multiplied by b^(3/2)
    c["B1"] = b1 <= 1
    b2 = parts["calK"] * parts["F"] * parts["cNq"] / (D("1.13") * (1 - q / P["Rb"]))
    c["B2"] = b2 <= 1
    # ln(K F (1-q/b)^(b-q)) + q : must be <= ln 2 + q ; the text's chain gives <= ln 2 - q^2/b
    lnKFP = parts["calK"].ln() + parts["F"].ln() + (b - q) * ch.log1p_(-q / b)
    c["KFP<=2"] = lnKFP <= D(2).ln()
    m = dict(b1=b1, b2=b2, mus_over_eps3=P["mus"] / (eps / 3), s5a=ns * x / eps, s5b=ns * (D2 + 1) * q / b / D("0.01"),
             lnKFP_plus_q=lnKFP + q, u4=v)
    # the extra condition of b_A: kappa_rec + 4 >= D2
    rho_rec = ch.ceil_((2 * q + (4 / eps).ln()) / lnb)
    krec = 26 * (3 * (P["j"] + 1) + rho_rec) + 1
    m["krec4_over_D2"] = (krec + 4) / D2
    return c, m, P

def qs_of(delta, B):
    top = ch.floor_((((D(1) / 3) - delta) * B * LN2).exp())
    out = []
    for q in (D(1), D(2), D(3), D(10), ch.floor_(top.sqrt()), top):
        if 1 <= q <= top and q not in out:
            out.append(q)
    return out

def allok(delta, B, K, deep=False):
    bad = []
    worst = {}
    for q in qs_of(delta, B):
        c, m, P = one(delta, B, q, K)
        for k, v in c.items():
            if not v:
                bad.append("%s at q=%s" % (k, f(q, 4)))
        if deep and m and m["krec4_over_D2"] < 1:
            bad.append("kappa_rec+4>=D2 at q=%s" % f(q, 4))
        for k, v in m.items():
            if k in ("mus_over_eps3", "krec4_over_D2"):
                worst[k] = min(worst.get(k, v), v)
            else:
                worst[k] = max(worst.get(k, v), v)
    return (not bad), bad, worst

def threshold(delta, K, deep):
    B = D(100); lo = None
    while B < D(10) ** 9:
        if allok(delta, B, K, deep)[0]:
            break
        lo = B; B *= D("1.25")
    hi = B
    if lo is not None:
        for _ in range(40):
            mid = (lo + hi) / 2
            if allok(delta, mid, K, deep)[0]:
                hi = mid
            else:
                lo = mid
            if hi - lo < hi * D("0.002"):
                break
    return lo, hi

print("== (1) the repaired hypotheses of section 5.3 on the test set q in {1, 2, 3, 10, sqrt(top), top}")
for delta in (D("0.30"), D("0.2"), D("0.1"), D("0.05")):
    K = consts(delta)
    rs, dp, r2p, g0, D0, D2 = K
    lo, hi = threshold(delta, K, False)
    ok, bad, w = allok(delta, hi, K, False)
    print("delta=%s: r*=%s rho2'=%s D2=%s ; all of (S4)(i)-(viii), (S5), (B1), (B2), KFP<=2 hold from log2 b = %s on (test set)" % (
        delta, rs, r2p, D2, f(hi, 6)))
    if lo is not None:
        print("   failing just below (log2 b = %s): %s" % (f(lo, 6), "; ".join(allok(delta, lo, K, False)[1][:4])))
    else:
        print("   (already at log2 b = 100, the least value allowed by (i))")
    print("   at the threshold: (B1) left/right = %s ; (B2) left/right = %s ; min mu*/(eps/3) = %s ; n*x/b^(-delta/2) = %s ; n*(D2+1)q/b / 0.01 = %s ; U4 bound = 1 + %s eps ; max of ln(KF(1-q/b)^(b-q)) + q = %s" % (
        f(w["b1"]), f(w["b2"], 6), f(w["mus_over_eps3"]), f(w["s5a"]), f(w["s5b"]), f(w["u4"]), f(w["lnKFP_plus_q"])))
    for t in ("1.1", "2", "10", "100"):
        ok2, bad2, w2 = allok(delta, hi * D(t), K, False)
        print("   at %sx: all hold: %s ; (B1) %s ; (B2) %s ; min mu*/(eps/3) = %s%s" % (
            t, ok2, f(w2["b1"]), f(w2["b2"], 6), f(w2["mus_over_eps3"]), "" if ok2 else " ; FAIL: " + "; ".join(bad2[:3])))
    lo2, hi2 = threshold(delta, K, True)
    print("   with kappa_rec + 4 >= D2 as well (b_A): from log2 b = %s on (ln b = %s, delta^3 ln b = %s)%s" % (
        f(hi2, 6), f(hi2 * LN2, 6), f(delta ** 3 * hi2 * LN2),
        "" if lo2 is None else " ; failing just below: " + "; ".join(allok(delta, lo2, K, True)[1][:3])))

print("\n== (2) delta near 1/3: (S4)(i)-(viii) and the bound of Corollary U4 (prime b), q in the test set")
for delta in (D("0.32"), D("0.33"), D("0.333"), D("0.3333"), D("0.333333")):
    row = []
    for B in (D(100), D(150), D(300), D(1000), D(10) ** 4, D(10) ** 6):
        worst = None; worstc = None; good = True; qtop = None
        for q in qs_of(delta, B):
            P = ch.params(delta, B, q)
            c = ch.S4(P)
            v, parts = ch.bound_U4(P, False)
            vc, partsc = ch.bound_U4(P, True)       # composite b, the two omega conditions at equality
            if not all(c.values()) or P["mus"] < P["eps"] / 3 or v is None or vc is None:
                good = False
                continue
            worst = v if worst is None else max(worst, v)
            worstc = vc if worstc is None else max(worstc, vc)
            qtop = q
        row.append("log2b=%s: top q=%s S4=%s bound: prime 1+%s eps, composite 1+%s eps" % (
            f(B, 7), "%.4g" % float(qtop) if qtop is not None and qtop < D(10) ** 300 else "10^%.0f" % float(qtop.log10()) if qtop is not None else "-",
            good, f(worst) if worst is not None else "-", f(worstc) if worstc is not None else "-"))
    print("delta=%s:\n   %s" % (delta, "\n   ".join(row)))

# (3) The constant 7 of Corollary U4 on the upper range of delta, and the remark "(prime b: <= 1 + 2.5 eps)" of 4.4.
#     q: the test set and a geometric grid of 12 values in [1, top].
def qgrid(delta, B):
    top = ch.floor_((((D(1) / 3) - delta) * B * LN2).exp())
    out = qs_of(delta, B)
    if top > 3:
        lt = top.ln()
        for i in range(1, 12):
            q = ch.floor_((lt * i / 12).exp())
            if 1 <= q <= top and q not in out:
                out.append(q)
    return out

def worst_bounds(delta, B):
    wp = wc = None; good = True
    for q in qgrid(delta, B):
        P = ch.params(delta, B, q)
        v, _ = ch.bound_U4(P, False)
        vc, _ = ch.bound_U4(P, True)
        if not all(ch.S4(P).values()) or P["mus"] < P["eps"] / 3 or v is None or vc is None:
            good = False
            continue
        wp = v if wp is None else max(wp, v)
        wc = vc if wc is None else max(wc, vc)
    return good, wp, wc

print("\n== (3) the bound of Corollary U4 from log2 b = max(100, 24.1/delta) on, at 1x, 1.1x, 1.5x, 2x, 4x, 10x, 100x, 10^4x")
allp = allc = D(0); allgood = True
for ds in ("0.05", "0.1", "0.15", "0.2", "0.21", "0.22", "0.23", "0.24", "0.25", "0.26", "0.27", "0.28", "0.29", "0.30", "0.31", "0.32", "0.33",
           "0.333", "0.3333", "0.33333", "0.333333"):
    delta = D(ds)
    B0 = max(D(100), D("24.1") / delta)
    mp = mc = D(0); atp = atc = None; good = True
    for t in ("1", "1.1", "1.5", "2", "4", "10", "100", "10000"):
        g, wp, wc = worst_bounds(delta, B0 * D(t))
        good = good and g
        if wp is not None and wp > mp:
            mp, atp = wp, t
        if wc is not None and wc > mc:
            mc, atc = wc, t
    # least multiple of B0 (scan) from which the prime bound is <= 2.5 on the grid
    t25 = None
    for t in ("1", "1.1", "1.25", "1.5", "2", "3", "4", "6", "8", "12", "16", "24", "32", "48", "64", "100", "200", "400", "1000", "10000", "100000", "1000000"):
        g, wp, wc = worst_bounds(delta, B0 * D(t))
        if g and wp is not None and wp <= D("2.5"):
            t25 = t
            break
    allp = max(allp, mp); allc = max(allc, mc); allgood = allgood and good
    print("delta=%s: log2 b0 = %s ; (S4)(i)-(viii) on all: %s ; largest bound: prime 1+%s eps (at %sx), composite 1+%s eps (at %sx) ; prime <= 1+2.5 eps first at %s (log2 b = %s, (1-3 delta) ln b = %s)" % (
        ds, f(B0, 5), good, f(mp), atp, f(mc), atc, (t25 + "x") if t25 else "none on the scan",
        f(B0 * D(t25), 6) if t25 else "-", f((1 - 3 * delta) * B0 * D(t25) * LN2) if t25 else "-"))
print("over all of these: (S4)(i)-(viii) hold: %s ; largest prime bound 1+%s eps ; largest composite bound 1+%s eps (the claim is 7)" % (allgood, f(allp), f(allc)))

# (4) Proposition 5.1's second bound "<= 3 eps P_b(1_J) for b >= b_5(delta)": the value of
#     [K F c_N^q T0 + 2 b^-4 + (q/R_b)(1 + 7 eps)]/eps on the same grid, and where it is first <= 3.
def worst_p51(delta, B):
    w = None; good = True
    for q in qgrid(delta, B):
        P = ch.params(delta, B, q)
        v, parts = ch.bound_U4(P, False)
        if not all(ch.S4(P).values()) or P["mus"] < P["eps"] / 3 or v is None:
            good = False
            continue
        val = parts["calK"] * parts["FT0_over_eps"] + 2 * P["b"] ** -4 / P["eps"] + parts["q_over_Rb_over_eps"] * (1 + 7 * P["eps"])
        w = val if w is None else max(w, val)
    return good, w

print("\n== (4) Proposition 5.1, second bound, in units of eps (the claim is 3), from log2 b0 = max(100, 24.1/delta) on")
for ds in ("0.05", "0.1", "0.2", "0.25", "0.27", "0.28", "0.30", "0.32", "0.33", "0.333", "0.3333", "0.333333"):
    delta = D(ds)
    B0 = max(D(100), D("24.1") / delta)
    g0, w0 = worst_p51(delta, B0)
    t3 = None
    for t in ("1", "1.1", "1.25", "1.5", "2", "3", "4", "6", "8", "12", "16", "24", "32", "48", "64", "100", "200", "400", "1000", "10000", "100000", "1000000"):
        g, w = worst_p51(delta, B0 * D(t))
        if g and w is not None and w <= 3:
            t3 = t
            break
    print("delta=%s: at log2 b0 = %s: %s eps ; <= 3 eps first at %s (log2 b = %s, (1-3 delta) ln b = %s)" % (
        ds, f(B0, 5), f(w0), (t3 + "x") if t3 else "none on the scan", f(B0 * D(t3), 6) if t3 else "-",
        f((1 - 3 * delta) * B0 * D(t3) * LN2) if t3 else "-"))
