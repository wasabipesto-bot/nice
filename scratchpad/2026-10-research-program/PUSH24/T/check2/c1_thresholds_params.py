#!/usr/bin/env python3
"""Independent recomputation (checker, 2026-12-12): thresholds, recursion, parameters, range conditions,
the 'floor' kernel constant.  Standard library only.  Run: nice -n 19 timeout 300 python3 -I c1_thresholds_params.py"""
import math
from decimal import Decimal as Dc, getcontext
getcontext().prec = 60
LN2 = Dc(2).ln()
FAILS = []


def chk(name, cond, info=""):
    print(("OK   " if cond else "FAIL ") + name + ("   " + info if info else ""))
    if not cond:
        FAILS.append(name)


# ---------------------------------------------------------------- recursion, from scratch
def cdiv(x, y):
    return -((-x) // y)


def clog2(n):  # ceil(log2 n), n >= 1
    return (n - 1).bit_length()


def rec(base2, new):
    out = {1: (0, 0, 0, 1)}
    if base2:
        out[2] = base2
    for d in range(3 if base2 else 2, 8):
        a, e, c, f = out[d - 1]
        eD = 4 * e + 2
        aD = 2 * a + 6 * e + 5 + clog2(d)
        if new:
            fD = max(2 * f + 2 * e + 2, d * (2 * e + 2) - eD, cdiv(d * (2 * f + 2 * e + 2), d - 1) - eD)
            cD = max(a + 3 * e + 3 * f + c + 5, d * (a + 3 * e + 4) - aD,
                     cdiv(d * (a + 3 * e + c + 3 * f + 6), d - 1) - aD)
        else:
            fD = max(2 * f + 4 * e + 4, d * (4 * e + 4) - eD, cdiv(d * (2 * f + 2 * e + 2), d - 1) - eD)
            cD = max(2 * a + 6 * e + 3 * f + c + 11, d * (2 * a + 6 * e + 11) - aD,
                     cdiv(d * (a + 3 * e + c + 3 * f + 6), d - 1) - aD)
        out[d] = (aD, eD, cD, fD)
    return out


OLD = rec(None, False)
NEW = rec((3, 2, 13, 4), True)
print("written recursion:", {d: OLD[d] for d in range(2, 7)})
print("new recursion    :", {d: NEW[d] for d in range(2, 7)})
chk("written table reproduced (6,2,16,6) (31,10,74,26) (129,42,403,134) (518,170,2087,690) (2064,682,10338,3422)",
    [OLD[d] for d in range(2, 7)] == [(6, 2, 16, 6), (31, 10, 74, 26), (129, 42, 403, 134), (518, 170, 2087, 690),
                                      (2064, 682, 10338, 3422)])
chk("new table (3,2,13,4) (25,10,39,14) (117,42,141,50) (494,170,741,260) (2016,682,4032,1370)",
    [NEW[d] for d in range(2, 7)] == [(3, 2, 13, 4), (25, 10, 39, 14), (117, 42, 141, 50), (494, 170, 741, 260),
                                      (2016, 682, 4032, 1370)])
for d in range(2, 7):
    a, e, c, f = NEW[d]
    print("   d=%d g'=2e+f=%d g''=e+f=%d 2a+c+4=%d" % (d, 2 * e + f, e + f, 2 * a + c + 4))
# which entry of each maximum binds (new)
for d in range(3, 7):
    a, e, c, f = NEW[d - 1]
    eD = 4 * e + 2
    aD = 2 * a + 6 * e + 5 + clog2(d)
    F = (2 * f + 2 * e + 2, d * (2 * e + 2) - eD, cdiv(d * (2 * f + 2 * e + 2), d - 1) - eD)
    C = (a + 3 * e + 3 * f + c + 5, d * (a + 3 * e + 4) - aD, cdiv(d * (a + 3 * e + c + 3 * f + 6), d - 1) - aD)
    print("   d=%d f-entries %s  c-entries %s" % (d, F, C))
# main case derived directly from the proof text (not from the recursion): constants of the step
ok = True
for d in range(3, 8):
    a, e, c, f = NEW[d - 1]
    A_, E_, C_, F_ = NEW[d]
    # Q = d q0 q1, q0 <= 2^(a+3e) delta^-2e, q1 <= 8/eta = 2^(a+3e+5) delta^-(2e+2)
    ok &= (d <= 2 ** clog2(d)) and A_ >= (a + 3 * e) + (a + 3 * e + 5) + clog2(d) and E_ >= 2 * e + 2 * e + 2
    # ||q1 beta|| <= 4 eps/(eta H) <= 8 eps/(eta M): 2^3 * 2^(c+3f) * 2^(a+3e+2)
    ok &= C_ >= 3 + (c + 3 * f) + (a + 3 * e + 2) and F_ >= 2 * f + (2 * e + 2)
    # eps <= eta/16 <=> M^(d-1) >= 2^((c+3f)+(a+3e+2)+4) delta^-(2f+2e+2)
    X2e, X2d = (c + 3 * f) + (a + 3 * e + 2) + 4, 2 * f + 2 * e + 2
    # eta H >= 2 with H = M-1 >= M/2 <=> M >= 4/eta = 2^(a+3e+4) delta^-(2e+2)
    X1e, X1d = a + 3 * e + 4, 2 * e + 2
    # also need delta^2 M >= 4 and M >= 2: X1 >= 16 delta^-2 since a+3e+4 >= 4 and 2e+2 >= 2
    ok &= X1e >= 4 and X1d >= 2
    # small case: M^d <= 2^(A+C) delta^-(E+F) in both small regions
    ok &= d * X1e <= A_ + C_ and d * X1d <= E_ + F_
    ok &= d * X2e <= (d - 1) * (A_ + C_) and d * X2d <= (d - 1) * (E_ + F_)
    ok &= f >= d - 1
for d in range(2, 8):
    a, e, c, f = NEW[d]
    ok &= f >= d and e <= f and a <= c + 1 and 2 * e + f >= 5 and e + f >= 5
chk("step d-1 -> d re-derived from the proof text, d = 3..7; props f>=d, e<=f, a<=c+1, g'>=5, e+f>=5", ok)
# d = 2: small case M < 2^8 delta^-3 -> M^2 < 2^16 delta^-6 needs a+c >= 16, e+f >= 6; main gives (3, 2, 5, 4)
chk("d=2: a+c=16, e+f=6 (small case), main-case constants 2^3 delta^-2 and 2^5 delta^-4 M^-2 fit (3,2,13,4)",
    3 + 13 >= 16 and 2 + 4 >= 6 and 5 <= 13)


# ---------------------------------------------------------------- thresholds
def root(c):
    """larger root of x = c ln(x+4), Newton from the right"""
    x = c * 20
    for _ in range(200):
        fx = x - c * (x + 4).ln()
        fp = 1 - c / (x + 4)
        x = x - fx / fp
    assert x > c - 4
    return x


def thr(g, k):
    c = Dc(g) if k is None else Dc(g) * Dc(k) / (Dc(k) - 1)
    return root(c)


TAB = {  # blueprint §2.1 table (k = 2, 4, 16, inf)
    "S1": ((10, 46, 218), {2: (91.10, 587.15, 3566.71), 4: (54.18, 362.03, 2243.20), 16: (40.48, 276.58, 1734.94),
                           None: (37.18, 255.75, 1610.29)}),
    "S2": ((8, 34, 134), {2: (68.55, 409.71, 2043.31), 4: (40.48, 251.25, 1278.66), 16: (30.12, 191.29, 985.90),
                          None: (27.63, 176.69, 914.20)}),
    "S3": ((6, 24, 92), {2: (47.24, 269.31, 1323.10), 4: (27.63, 163.96, 824.23), 16: (20.46, 124.26, 633.74),
                         None: (18.75, 114.62, 587.15)}),
}
okt = True
for st, (gs, rows) in TAB.items():
    for k, vals in rows.items():
        got = [thr(g, k) for g in gs]
        line = "  ".join("%.4f(2^%.2f)" % (float(x), float(x / LN2)) for x in got)
        print("   %s k=%s: %s   blueprint %s" % (st, k, line, vals))
        for x, v in zip(got, vals):
            # the blueprint rounds to 2 decimals; a sufficient condition must be rounded UP
            okt &= abs(float(x) - v) <= 0.006
            if float(x) > v + 1e-12:
                print("      NOTE: %s k=%s entry %.2f is below the exact root %.6f (rounded down)" % (st, k, v, float(x)))
chk("all S1-S3 table entries within 0.006 of the exact root", okt)
for g, x in zip((10, 46, 218), ("151.38", "946.23", "5650.73")):
    print("   written x0(%d) = %.6f (PROOF: %s)" % (g, float(root(Dc(3 * g))), x))
# base 2 values quoted in §0 (k = 4)
for st, (gs, rows) in TAB.items():
    print("   %s k=4 base 2: %s" % (st, ["2^%.1f" % float(thr(g, 4) / LN2) for g in gs]))
# k = 3 and 8 rows (used for the 2^64 example)
for st, (gs, rows) in TAB.items():
    for k in (3, 8):
        print("   %s k=%d: %s" % (st, k, ["%.3f" % float(thr(g, k)) for g in gs]))


# ---------------------------------------------------------------- b = 2^64 and 2^59, squares
def K_holds(n2, g, k):
    lb = Dc(n2) * LN2
    return Dc(k * g) * (lb + 4).ln() <= Dc(k - 1) * lb


for n2 in (59, 64):
    for st, g in (("S1", 10), ("S2", 8), ("S3", 6)):
        ks = [k for k in range(2, 400) if K_holds(n2, g, k)]
        print("   b=2^%d squares %s (g=%d): least k with (K_k): %s" % (n2, st, g, ks[0] if ks else "none"))
        if ks:
            k = ks[0]
            lb = Dc(n2) * LN2
            margin = Dc(k - 1) * lb - Dc(k * g) * (lb + 4).ln()
            print("      margin (k-1) ln b - k g ln(ln b + 4) = %.5f" % float(margin))
chk("2^64 squares: S1 needs k=8, S2 k=4, S3 k=3 (blueprint §0)",
    [min(k for k in range(2, 400) if K_holds(64, g, k)) for g in (10, 8, 6)] == [8, 4, 3])


# ---------------------------------------------------------------- parameters and range conditions
def params(e, f, k, L, ap, k0, A, lamK1=None, dy=False):
    k2 = (k + 1) // L + 1
    if dy:
        m = 2 * (ap + k0 + 2 * A + 2 * k2 + 7)
        Y = 2 * (k - 1) * m + ap + k0 + 2 * A + 4
    else:
        m = ap + k0 + 2 * A + 3 + k2
        Y = (k - 1) * m + ap + k0 + 2 * A + 4
    K1 = e * k * m + ap + 1
    K2 = f * k * m + k0 + 1
    Lam = K1 if lamK1 is None else lamK1
    D = Lam + 2 * K1 + K2 + A + Y + 2
    W = 2 * D + 17 * (K1 + 2) * Y * (L + 1)
    return dict(k2=k2, m=m, K1=K1, K2=K2, Y=Y, D=D, W=W)


print("range conditions, d = 2, a' = 0, kappa0 = 1, prime power b = 2^n (lambda_b = 1):")
for n2 in (59, 64):
    for st, (e, f), dy in (("S1", (2, 6), False), ("S2", (2, 4), False), ("S3", (2, 4), True)):
        g = (e + f) if dy else (2 * e + f)
        for k in (2, 3, 4, 8):
            if not K_holds(n2, g, k):
                continue
            for A in (1,):
                p = params(e, f, k, n2, 0, 1, A, dy=dy)
                wl = max(p["W"], 10 ** 6 * p["D"] ** 2)
                print("   b=2^%d %s k=%d: m=%d K1=%d K2=%d Y=%d D=%d W=%d; least w (C=0) = max(W, 1e6 D^2) = %.4g"
                      " (= 2^%.1f); A=1 needs w <= b = 2^%d: %s"
                      % (n2, st, k, p["m"], p["K1"], p["K2"], p["Y"], p["D"], p["W"], wl, math.log2(wl), n2,
                         "window non-empty" if wl <= 2 ** n2 else "EMPTY at A=1"))
# D table of §2.1 (k = 4, prime power, a'=0, A=1) and k = 16
for k, want in ((4, (316, 1268, 4964)), (16, (1240, 5048, 19832))):
    got = []
    for d in (2, 3, 4):
        a, e, c, f = NEW[d]
        got.append(params(e, f, k, 100, 0, 1, 1)["D"])
    chk("S2 D at k=%d = %s" % (k, want), tuple(got) == want, str(got))
chk("S3 D at k=4, d=2 = 1119", params(2, 4, 4, 100, 0, 1, 1, dy=True)["D"] == 1119)
# written D(1) for comparison
for d, (a, e, c, f) in ((2, OLD[2]), (3, OLD[3]), (4, OLD[4])):
    g = 2 * e + f
    m0 = math.ceil(1.8 + 1 / (2 * g)) + 4
    K1, K2 = e * m0 + 1, f * m0 + 2
    D = K1 + K2 + 0 + math.ceil(2.2 + m0 / 3) + 4
    print("   written D(1), d=%d: %d" % (d, D))


# ---------------------------------------------------------------- exact integer checks of §2.2/§2.3 at the least b
def least_int_b(g, k):
    """least INTEGER b (not only powers of 2) with (ln b + 4)^(kg) <= b^(k-1): from the root, then adjust"""
    x = thr(g, k)
    b = int(x.exp())
    while not (Dc(k * g) * (Dc(b).ln() + 4).ln() <= Dc(k - 1) * Dc(b).ln()):
        b += 1
    while b > 2 and (Dc(k * g) * (Dc(b - 1).ln() + 4).ln() <= Dc(k - 1) * Dc(b - 1).ln()):
        b -= 1
    return b


okp = True
ncase = 0
for st, dy in (("S1", False), ("S2", False), ("S3", True)):
    for d in (2, 3):
        a, e, c, f = (OLD if st == "S1" else NEW)[d]
        g = (e + f) if dy else (2 * e + f)
        for k in (2, 3, 4, 8):
            b = least_int_b(g, k)
            L = b.bit_length() - 1
            lb = Dc(b).ln()
            G = lb + 4
            for ap in (0, 1, 3):
                for k0 in (1, 2):
                    for A in (1, 2, 5):
                        ncase += 1
                        p = params(e, f, k, L, ap, k0, A, dy=dy)
                        m, K1, K2, Y, D, W, k2 = (p[x] for x in ("m", "K1", "K2", "Y", "D", "W", "k2"))
                        c0 = 2 * ap + k0 + 3
                        # side conditions
                        side = (2 ** (2 * a + c + 4) <= b) if not dy else (5 * 2 ** (2 * a + c + 4) <= b)
                        okp &= side
                        okp &= b > 1024 and G ** g <= b  # G^g <= b
                        okp &= c0 * G.ln() <= (ap + k0 + 1) * lb  # G^c0 <= b^(a'+k0+1)
                        okp &= 2 ** (k + 1) <= b ** k2
                        # hQ, hV, hp, hs in exact integers (T0 = b^(k m))
                        if d == 2:   # exact integers (d = 3 in 60-digit logs: the integers are too big)
                            Q = 2 ** a * b ** (ap + e * k * m)
                            V = 2 ** (c + 1) * b ** (k0 + f * k * m)
                            okp &= Q <= b ** K1 and V <= b ** K2
                            okp &= 2 * Q * Q <= b ** (2 * K1 - 1) and 2 * V + 1 <= b ** K2
                        else:
                            lQ = a * LN2 + (ap + e * k * m) * lb
                            lV = (c + 1) * LN2 + (k0 + f * k * m) * lb
                            okp &= lQ <= K1 * lb and LN2 + 2 * lQ <= (2 * K1 - 1) * lb
                            okp &= Dc(4).ln() + lV <= K2 * lb
                        okp &= K1 + K2 + 2 <= D and 2 * K1 - 1 <= D and K2 <= D and 2 * D <= W
                        # E_small exponent
                        if not dy:
                            Es = (k + 1) * LN2 + lb + c0 * G.ln() - m * lb
                        else:
                            N = a + 1 + e * k * (m * (L + 1) + 2)
                            Es = (k + 1) * LN2 + lb + c0 * G.ln() + Dc(N).ln() - m * lb
                        okp &= Es <= -(2 * A + 1) * lb
                        # E_big: 2 G^(p0+s0) * 3 b^-Y with p0+s0 <= 2K1-1+K2, real logs
                        Eb = Dc(6).ln() + (2 * K1 - 1 + K2) * G.ln() - Y * lb
                        okp &= Eb <= -(2 * A + 2) * lb
                        okp &= D >= K2 + A + Y + 1 and W - 2 * D >= K1 + 2 + Y
                        okp &= 17 * Y * (L + 1) * math.log(25 / 24) >= Y * float(lb)
chk("§2.2/§2.3 at the least INTEGER b for each (stage, d, k): side conditions, hQ/hV/hp/hs exact, "
    "E_small <= b^-(2A+1), E_big <= b^-(2A+2) in 60-digit logs: %d sets" % ncase, okp)


# ---------------------------------------------------------------- the 'floor': L1 norm of one digit's kernel
def phi_abs(x, b):
    s = math.sin(math.pi * x)
    if abs(s) < 1e-15:
        return 1.0
    return abs(math.sin(math.pi * b * x) / (b * s))


def env_sum(b, c, sub=40):
    """sum over cells a of max_{t in [a/b,(a+1)/b]} |phi1(t - c)| (sampled finely + endpoints)"""
    tot = 0.0
    for a in range(b):
        mx = 0.0
        for i in range(sub + 1):
            t = (a + i / sub) / b
            mx = max(mx, phi_abs(t - c, b))
        tot += mx
    return tot


print("floor: one-digit L1 envelope sum versus (2/pi) ln b + 2")
for n in (8, 10, 12, 14):
    b = 2 ** n
    s0 = env_sum(b, 0.0)
    s1 = env_sum(b, 0.5 / b)
    print("   b=2^%d: centre on a cell edge %.4f, centre mid-cell %.4f, (2/pi)ln b = %.4f, const = %.3f / %.3f"
          % (n, s0, s1, 2 / math.pi * math.log(b), s0 - 2 / math.pi * math.log(b), s1 - 2 / math.pi * math.log(b)))
for d in (2, 3, 4):
    for cst in (2.0, 1.0):
        x = 2.0
        while ((2 / math.pi) * x + cst) ** (2 * d) >= math.exp(x):
            x += 0.001
        print("   ideal floor d=%d with constant %.1f: ln b > %.2f" % (d, cst, x))
print("FAILURES:", len(FAILS), FAILS)
