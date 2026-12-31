#!/usr/bin/env python3
"""Referee B, pull request 290: own exact evaluation of the C4.79 majorant.

Written from TRANSFER.md sections 1 to 2.3 and the statement of C4.79 (`twice_cutoff`, `upper`, `depth`,
`Grid`) as compile-2026-12-30d/REPORT.md prints it. Not derived from the contributed check.py.

upper(M, 2D, R, w) with w = 1/(4M) is 4D*[A1 + A2 + A3],
  A1 = (32448 + 194688*depth(M)) * (4M)^2 / R
  A2 = 6912 * (2D)^(5/3) * (4M) / R^2
  A3 = 61406100 * pi^2 * (4M) / R^(2/3)
The ratio of term k to its share 1/(3 G^E) is rho_k = 3 * 4D * A_k * G^E.
Every decision is exact: a product of rational bases to rational powers is compared with a rational number
after raising both sides to the common denominator of the exponents (integers and Fractions only).
pi is enclosed by 333/106 < pi < 355/113. Logarithms (floats) are used ONLY to propose rational bounds,
which are then verified exactly; printed ratios are those verified enclosures.
Usage: b290.py finite | mutants | record [case names...]
"""
import sys, math
from fractions import Fraction as F

MAXBITS = 40_000_000          # size limit: no single power above this many bits is formed
PI_HI, PI_LO = F(355, 113), F(333, 106)
C1A, C1B, C2, C3 = 32448, 194688, 6912, 61406100


def lg(x):
    x = F(x)
    return math.log(x.numerator) - math.log(x.denominator)


def powF(base, e):
    base = F(base)
    est = abs(e) * max(base.numerator.bit_length(), base.denominator.bit_length())
    if est > MAXBITS:
        raise RuntimeError("size limit")
    return base ** e


def merge(factors):
    fac = {}
    for bse, e in factors:
        bse, e = F(bse), F(e)
        if bse <= 0:
            raise ValueError("nonpositive base")
        if bse == 1 or e == 0:
            continue
        fac[bse] = fac.get(bse, F(0)) + e
    return {k: v for k, v in fac.items() if v != 0}


def prod_le(factors, x):
    """Exact: prod base^exp <= x (x > 0)."""
    fac = merge(list(factors) + [(F(x), -1)])
    L = 1
    for e in fac.values():
        L = L * e.denominator // math.gcd(L, e.denominator)
    pos, neg = F(1), F(1)
    for bse, e in fac.items():
        k = int(e * L)
        if k > 0:
            pos *= powF(bse, k)
        else:
            neg *= powF(bse, -k)
    return pos <= neg


def lgprod(factors):
    return sum(float(F(e)) * lg(b) for b, e in factors)


def from_log(t, rel):
    """A rational close to exp(t)*(1+rel), as mantissa * 2^e."""
    t2 = t / math.log(2)
    e = math.floor(t2)
    mant = 2 ** (t2 - e) * (1 + rel)
    return F(mant) * (F(2) ** e if e >= 0 else F(1, 2 ** (-e)))


def bracket(factors):
    """Verified rational (lo, hi) with lo < prod <= hi... lo < prod verified, prod <= hi verified."""
    t = lgprod(factors)
    rel = 1e-9
    for _ in range(12):
        hi, lo = from_log(t, rel), from_log(t, -rel)
        if prod_le(factors, hi) and not prod_le(factors, lo):
            return lo, hi
        rel *= 10
    raise RuntimeError("bracket failed")


def scale(fl, s):
    return [(b, F(e) * s) for b, e in fl]


def iroot_floor(n, k):
    if n < 2:
        return n
    if k == 1:
        return n
    if k == 2:
        return math.isqrt(n)
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x ** (k - 1)) // k
        if y >= x:
            break
        x = y
    while x ** k > n:
        x -= 1
    while (x + 1) ** k <= n:
        x += 1
    return x


def ceil_val(factors):
    """Exact ceiling of a product of rational bases to rational powers."""
    fac = merge(factors)
    L = 1
    for e in fac.values():
        L = L * e.denominator // math.gcd(L, e.denominator)
    V = F(1)
    for bse, e in fac.items():
        V *= powF(bse, int(e * L))
    n, d = V.numerator, V.denominator      # value = (n/d)^(1/L)
    k = iroot_floor(n // d, L)
    while F(k) ** L < V:
        k += 1
    while k > 0 and F(k - 1) ** L >= V:
        k -= 1
    return k


def depth(M):
    return M.bit_length()               # 0 at 0, else 1 + floor(log2 M)


def ratio_factors(D, M, Gf, Rf, E, pi):
    h = depth(M)
    r1 = [(3, 1), (4 * D, 1), (C1A + C1B * h, 1), (4 * M, 2)] + scale(Rf, -1) + scale(Gf, E)
    r2 = [(3, 1), (4 * D, 1), (C2, 1), (2 * D, F(5, 3)), (4 * M, 1)] + scale(Rf, -2) + scale(Gf, E)
    r3 = [(3, 1), (4 * D, 1), (C3, 1), (pi, 2), (4 * M, 1)] + scale(Rf, F(-2, 3)) + scale(Gf, E)
    return r1, r2, r3


def evaluate(D, M, Gf, Rf, E=10, need_lo=False):
    """Returns dict: per term exact holds (rho_k <= 1), enclosures, and the total verdict."""
    hiF = ratio_factors(D, M, Gf, Rf, E, PI_HI)
    loF = ratio_factors(D, M, Gf, Rf, E, PI_LO)
    out = {}
    his, los = [], []
    for k in range(3):
        out["holds%d" % (k + 1)] = prod_le(hiF[k], 1)
        lo, _ = bracket(loF[k])
        _, hi = bracket(hiF[k])
        his.append(hi)
        los.append(lo)
        out["rho%d" % (k + 1)] = (lo, hi)
    out["total_holds"] = sum(his) <= 3          # upper <= G^-E proved exactly
    out["total_fails"] = sum(los) > 3           # upper > G^-E proved exactly
    return out


def fmt(fr):
    if fr == 0:
        return "0"
    t = lg(fr) / math.log(10)
    e = math.floor(t)
    return "%.6fe%d" % (10 ** (t - e), e)


def rho_str(o):
    return " ".join("rho%d=[%s,%s]" % (k, fmt(o["rho%d" % k][0]), fmt(o["rho%d" % k][1])) for k in (1, 2, 3))


# ---------------------------------------------------------------- finite statement (Scale)

def scale_case(X, G, k=36, Rmul=1, Dfun=None, Mfun=None, E=10, label=""):
    X, G = F(X), F(G)
    R = X ** 3 * G ** k * Rmul
    D = math.ceil(X * G) if Dfun is None else Dfun(X, G)
    M = math.ceil(X * G ** 3 / 4) if Mfun is None else Mfun(X, G)
    h = depth(M)
    chk = {
        "D<=2XG": D <= 2 * X * G,
        "XG3<=4M": X * G ** 3 <= 4 * M,
        "4M<=4XG3": 4 * M <= 4 * X * G ** 3,
        "48D<=4M(short)": 48 * D <= 4 * M,
        "8M<=R(size)": 8 * M <= R,
        "Nw>=2(N=R)": R >= 8 * M,
        "depth<=G": h <= G,
        "root_large": (X * G ** 12) ** 3 <= R,
        "sixth": prod_le([(2 * D, F(5, 3))], (4 * X * G) ** 2),
        "reserve": 10 ** 12 <= G ** 10,
        "depth_cost": 32448 + 194688 * h <= 227136 * G,
    }
    o = evaluate(D, M, [(G, 1)], [(R, 1)], E)
    return D, M, h, chk, o


def finite():
    print("== finite_saving over a grid of (X, G, R); R = X^3 G^36 * Rmul, N = R")
    eps = F(1, 10 ** 12)
    Gs = [F(16), 16 + eps, F(33, 2), F(17), F(20), F(24), F(32), F(64), F(100), F(1024)]
    worst = [None, None, None]
    n = 0
    bad = []
    for G in Gs:
        Xs = {F(1), 1 + eps, F(3, 2), F(2), F(3), F(10), F(100), F(1000)}
        # either side of, and at, integral ceiling arguments
        for tgt in (1 / G, 4 / G ** 3):
            base = math.ceil(2 / tgt) if tgt * 2 > 1 else 1
            for j in (base, base + 1, base + 7):
                for off in (-eps, 0, eps):
                    x = tgt * (j + off)
                    if x >= 1:
                        Xs.add(x)
        # largest X allowed by depth(M) <= G: M = 2^floor(G) - 1, and the next one up
        gi = math.floor(G)
        top = F(4 * (2 ** gi - 1), 1) / G ** 3
        if top >= 1:
            Xs.add(top)
            Xs.add(top + eps)
        for X in sorted(Xs):
            for Rmul in (1, 2, 10 ** 6):
                D, M, h, chk, o = scale_case(X, G, Rmul=Rmul)
                if not chk["depth<=G"]:
                    continue  # outside the hypotheses of finite_saving
                n += 1
                okall = all(chk.values()) and o["holds1"] and o["holds2"] and o["holds3"] and o["total_holds"]
                if not okall:
                    bad.append((X, G, Rmul, chk, o))
                for k in range(3):
                    hi = o["rho%d" % (k + 1)][1]
                    if worst[k] is None or hi > worst[k][0]:
                        worst[k] = (hi, X, G, Rmul, D, M, h)
                if Rmul == 1 and (G in (16, 16 + eps, 1024)) and (X in (1, 1 + eps) or X == top):
                    print("X=%s G=%s D=%d M=%d depth=%d  %s" % (fmt(X), fmt(G), D, M, h, rho_str(o)))
    print("cases in range:", n, " failures:", len(bad))
    for b_ in bad[:5]:
        print("FAIL", b_)
    for k in range(3):
        hi, X, G, Rmul, D, M, h = worst[k]
        print("worst rho%d <= %s at X=%s G=%s Rmul=%s D=%d M=%d depth=%d" % (k + 1, fmt(hi), fmt(X), fmt(G), Rmul, D, M, h))


# ---------------------------------------------------------------- mutants

def least_G(pred, lo=F(2), hi=F(16), step=F(1, 8)):
    """Least G on the grid lo, lo+step, ..., hi from which pred holds at every grid point up to hi."""
    g = hi
    first_ok = None
    while g >= lo:
        if pred(g):
            first_ok = g
        else:
            break
        g -= step
    return first_ok


def mutants():
    eps = F(1, 10 ** 12)
    Xgrid = [F(1), 1 + eps, F(17, 16), F(3, 2), F(2), F(10)]

    def terms_at(G, k=36, E=10, Dfun=None, Mfun=None):
        res = []
        for X in Xgrid:
            D, M, h, chk, o = scale_case(X, G, k=k, Dfun=Dfun, Mfun=Mfun, E=E)
            res.append((X, D, M, h, chk, o))
        return res

    print("== M1: G >= 16 lowered (R = X^3 G^36, X over %d values incl. 1 and 1+1e-12; G on a 1/8 grid)" % len(Xgrid))
    cache = {}

    def T(G):
        if G not in cache:
            cache[G] = terms_at(G)
        return cache[G]

    for name, f in [
        ("first (rho1<=1)", lambda G: all(r[5]["holds1"] for r in T(G))),
        ("second (rho2<=1)", lambda G: all(r[5]["holds2"] for r in T(G))),
        ("third (rho3<=1)", lambda G: all(r[5]["holds3"] for r in T(G))),
        ("total upper<=G^-10", lambda G: all(r[5]["total_holds"] for r in T(G))),
        ("48Dw<=1 (short)", lambda G: all(r[4]["48D<=4M(short)"] for r in T(G))),
        ("Nw>=2 and 8M<=R", lambda G: all(r[4]["8M<=R(size)"] for r in T(G))),
        ("reserve 10^12<=G^10", lambda G: G ** 10 >= 10 ** 12),
    ]:
        print("  %-22s holds on the grid from G = %s up to 16" % (name, least_G(f)))
    for G in (F(16), F(13), F(12)):
        r = T(G)[0]
        print("  X=1 G=%s D=%d M=%d: %s  short=%s" % (G, r[1], r[2], rho_str(r[5]), r[4]["48D<=4M(short)"]))
    # closed forms of the Lean chain: least real G with a <= G^n
    for a, n, nm in [(87220224, 18, "first chain 87220224<=G^18"), (94319769600, 10, "third chain 94319769600<=G^10"),
                     (10 ** 12, 10, "reserve 10^12<=G^10"), (96, 2, "short 96<=G^2")]:
        g = a ** (1.0 / n)
        lo_, hi_ = F(g * (1 - 1e-9)), F(g * (1 + 1e-9))
        assert lo_ ** n < a <= hi_ ** n
        print("  %-32s least real G in [%.9f, %.9f]" % (nm, float(lo_), float(hi_)))

    print("== M2: X^3 G^36 <= R replaced by X^3 G^k <= R (R at its minimum)")
    for k in (35, 34, 30):
        f = lambda G, k=k: all(r[5]["total_holds"] and r[5]["holds3"] for r in terms_at(G, k=k))
        lg_ = least_G(f, lo=F(8), hi=F(128), step=F(1, 4))
        r = terms_at(F(16), k=k)[0]
        print("  k=%d: X=1 G=16 %s; all three shares hold for G >= %s (grid 1/4, X over the grid)" % (k, rho_str(r[5]), lg_))
    # least k at G = 16 for which every share holds
    for k in range(36, 20, -1):
        rs = terms_at(F(16), k=k)
        if not all(r[5]["holds1"] and r[5]["holds2"] and r[5]["holds3"] for r in rs):
            print("  at G=16 every share holds for k >= %d, fails at k = %d (%s)" % (k + 1, k, rho_str(rs[0][5])))
            break

    print("== M3: depth(M) <= G dropped")
    # at fixed (X, G), rho1 is affine in h = depth: find the largest h with total <= G^-10 (X=1, G=16, D=16, M=1024)
    for X, G in ((F(1), F(16)), (F(1), F(64))):
        D, M, h, chk, o = scale_case(X, G)
        R = X ** 3 * G ** 36
        base = 3 * 4 * D * (4 * M) ** 2 * G ** 10 / R           # rho1 = base*(C1A + C1B*h)
        rest = o["rho2"][1] + o["rho3"][1]
        hmax1 = (1 / base - C1A) / C1B
        hmaxT = ((3 - rest) / base - C1A) / C1B
        print("  X=%s G=%s: share of the first term holds iff depth <= %s; whole bound holds if depth <= %s" % (
            X, G, fmt(hmax1), fmt(hmaxT)))
    # an exact failure without the hypothesis: X = 2^k, G = 16: D = 2^(k+4), M = 2^(k+10), depth = k+11, R = 2^(3k+144)
    # upper >= 4D*A1 = (C1A + C1B*(k+11)) * 2^(2+(k+4)+2(k+12)-(3k+144)) = (C1A+C1B(k+11)) * 2^-114; target G^-10 = 2^-40
    lo, hi = 0, 1 << 70
    f = lambda k: (C1A + C1B * (k + 11)) > 2 ** 74          # first term alone exceeds G^-10
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid):
            hi = mid
        else:
            lo = mid + 1
    print("  X = 2^k, G = 16, R = X^3 G^36 (all hypotheses but depth<=G): the first term alone exceeds G^-10 iff k >= %d"
          " (depth %d); exact integer test" % (lo, lo + 11))
    assert f(lo) and not f(lo - 1)

    print("== M4: M = ceil(XG^2/4) in place of ceil(XG^3/4)")
    Mf = lambda X, G: math.ceil(X * G ** 2 / 4)
    for G in (F(16), F(64), F(95), F(96), F(97), F(200)):
        rs = terms_at(G, Mfun=Mf)
        print("  G=%s: 48Dw<=1 at all X: %s; X=1: D=%d M=%d %s total_holds=%s" % (
            G, all(r[4]["48D<=4M(short)"] for r in rs), rs[0][1], rs[0][2], rho_str(rs[0][5]), rs[0][5]["total_holds"]))
    f = lambda G: all(r[4]["48D<=4M(short)"] for r in terms_at(G, Mfun=Mf))
    print("  48Dw<=1 holds on the grid (step 1) from G = %s" % least_G(f, lo=F(16), hi=F(200), step=F(1)))

    print("== M5: D = ceil(XG^2) in place of ceil(XG)")
    Df = lambda X, G: math.ceil(X * G ** 2)
    for G in (F(16), F(17), F(32), F(48), F(49), F(64)):
        rs = terms_at(G, Dfun=Df)
        print("  G=%s: 48Dw<=1 at all X: %s; X=1: D=%d M=%d %s total_holds=%s" % (
            G, all(r[4]["48D<=4M(short)"] for r in rs), rs[0][1], rs[0][2], rho_str(rs[0][5]), rs[0][5]["total_holds"]))
    f = lambda G: all(r[4]["48D<=4M(short)"] and r[5]["total_holds"] and r[5]["holds3"] for r in terms_at(G, Dfun=Df))
    print("  48Dw<=1 and every share hold on the grid (step 1) from G = %s" % least_G(f, lo=F(16), hi=F(200), step=F(1)))

    print("== M6: exponent 10 replaced by E")
    for E in (11, 18):
        rs = terms_at(F(16), E=E)
        print("  E=%d, G=16, X=1: %s total_holds=%s total_fails=%s" % (E, rho_str(rs[0][5]), rs[0][5]["total_holds"], rs[0][5]["total_fails"]))
        ok = lambda G, E=E: all(r[5]["holds1"] and r[5]["holds2"] and r[5]["holds3"] for r in terms_at(F(G), E=E))
        lo_, hi_ = 16, 2 ** 20
        assert ok(hi_)
        while lo_ < hi_:
            mid = (lo_ + hi_) // 2
            if ok(mid):
                hi_ = mid
            else:
                lo_ = mid + 1
        print("  E=%d: least integer G with every share holding at every X of the grid (bisection): %d; at %d: %s" % (
            E, lo_, lo_ - 1, ok(lo_ - 1)))
    # largest E at G = 16, X = 1 for each share and for the total
    for k in (1, 2, 3):
        E = 10
        while True:
            rs = terms_at(F(16), E=E + 1)
            if not all(r[5]["holds%d" % k] for r in rs):
                break
            E += 1
            if E > 200:
                break
        print("  G=16: share %d holds at every X of the grid for E <= %d" % (k, E))
    E = 10
    while all(r[5]["total_holds"] for r in terms_at(F(16), E=E + 1)):
        E += 1
    print("  G=16: the whole majorant is <= G^-E at every X of the grid for E <= %d; at E=%d: %s" % (
        E, E + 1, [r[5]["total_fails"] for r in terms_at(F(16), E=E + 1)]))


# ---------------------------------------------------------------- record parameters

def record_case(b, c, g, i, d, E=10, check_paper=True, skip_ib=False, name=""):
    c, g = F(c), F(g)
    hyp_joint = {
        "b>=2": b >= 2, "c>=0": c >= 0, "gamma>=0": g >= 0, "36g<=1-4c": 36 * g <= 1 - 4 * c,
        "4<=gamma*i": 4 <= g * i, "i<=d": i <= d, "d<=b": d <= b,
    }
    hyp_two = {
        "c>0": c > 0, "gamma>0": g > 0, "100g<min(c,1-4c)": 100 * g < min(c, 1 - 4 * c),
        "ceil(100/g)<=i": math.ceil(F(100) / g) <= i, "i<=d": i <= d, "d<=b//10": d <= b // 10,
    }
    m = math.floor(c * i)
    r = i - m
    gi = g * i
    Xf = [(b, m)]
    Gf = [(b, gi)]
    Rf = [(b, r)]
    D = ceil_val(Xf + Gf)
    M = math.ceil(F(ceil_val(Xf + scale(Gf, 3)), 4))
    h = depth(M)
    Nexp = (1 - c + 6 * g) * d
    chk = {
        "D<=2XG": prod_le([(D, 1)] + scale(Xf + Gf, -1), 2),
        "XG3<=4M": prod_le(Xf + scale(Gf, 3) + [(4 * M, -1)], 1),
        "4M<=4XG3": prod_le([(M, 1)] + scale(Xf + scale(Gf, 3), -1), 1),
        "48D<=4M": 48 * D <= 4 * M,
        "8M<=R": prod_le([(8 * M, 1)] + scale(Rf, -1), 1),
        "R>=X3G36": prod_le(scale(Xf, 3) + scale(Gf, 36) + scale(Rf, -1), 1),
        "G>=16": prod_le([(16, 1)] + scale(Gf, -1), 1),
        "depth<=G": prod_le([(max(h, 1), 1)] + scale(Gf, -1), 1),
        "M<=b^i": prod_le([(M, 1), (b, -i)], 1),
        "R<=N(b^((1-c+6g)d))": r <= Nexp,
    }
    o = evaluate(D, M, Gf, Rf, E)
    print("[%s] b=%d c=%s gamma=%s i=%d d=%d | m=%d r=%d gamma*i=%s | D: %d bits, M: %d bits, depth=%d" % (
        name, b, c, g, i, d, m, r, gi, D.bit_length(), M.bit_length(), h))
    print("   joint hyps: %s" % ("all" if all(hyp_joint.values()) else "FAIL " + str([k for k, v in hyp_joint.items() if not v])))
    if check_paper:
        print("   equation_two hyps: %s" % ("all" if all(hyp_two.values()) else "FAIL " + str([k for k, v in hyp_two.items() if not v])))
    print("   derived: %s" % ("all" if all(chk.values()) else "FAIL " + str([k for k, v in chk.items() if not v])))
    print("   R = X^3 G^36 exactly (r = 3m + 36 gamma i): %s ; R = X^3 G^35 exactly: %s ; ci integral: %s ; gamma*i integral: %s" % (
        r == 3 * m + 36 * gi, r == 3 * m + 35 * gi, c * i == m, gi.denominator == 1))
    print("   %s ; shares: %s %s %s ; upper <= b^(-%d gamma i): %s" % (
        rho_str(o), o["holds1"], o["holds2"], o["holds3"], E, o["total_holds"]))
    sys.stdout.flush()
    return o


CASES = {
    # joint, smallest admissible: b = i = d = 144, c = 0, gamma = 1/36 (36 gamma = 1 - 4c, R = X^3 G^36)
    "J144": dict(b=144, c=0, g=F(1, 36), i=144, d=144),
    "J145": dict(b=145, c=0, g=F(1, 36), i=144, d=145),
    "J288eq": dict(b=288, c=F(1, 8), g=F(1, 72), i=288, d=288),
    "J300frac": dict(b=300, c=F(1, 8), g=F(1, 72), i=289, d=300),      # c*i and gamma*i non-integral
    "J1000": dict(b=1000, c=F(1, 5), g=F(1, 200), i=1000, d=1000),
    "J340frac": dict(b=340, c=F(1, 7), g=F(1, 84), i=340, d=340),       # 36g = 3/7 = 1-4c; gamma*i = 85/21
    # contributed controls, recomputed independently (b = 2^8 and b = 2^20)
    "C8a": dict(b=2 ** 8, c=F(1, 16), g=F(1, 48), i=192, d=192),
    "C8b": dict(b=2 ** 8, c=F(1, 16), g=F(1, 48), i=198, d=204),
    "C20a": dict(b=2 ** 20, c=F(19, 100), g=F(1, 1000), i=100000, d=100000),
    "C20b": dict(b=2 ** 20, c=F(19, 100), g=F(1, 1000), i=100050, d=100250),
    "C20c": dict(b=2 ** 20, c=F(19, 100), g=F(1, 1000), i=104850, d=104850),
    # equation_two, smallest admissible: b = 500010, i = d = 50001, gamma = 100/50001, c = 1/5
    "E500010": dict(b=500010, c=F(1, 5), g=F(100, 50001), i=50001, d=50001),
    "E500019": dict(b=500019, c=F(1, 5), g=F(100, 50001), i=50001, d=50001),
    "E603000": dict(b=603000, c=F(201, 1000), g=F(1, 600), i=60300, d=60300),   # gamma*i = 201/2, c*i non-integral
}


def mutant_records():
    print("== M7: 35 gamma <= 1 - 4c in place of 36 (equality, R = X^3 G^35)")
    record_case(140, 0, F(1, 35), 140, 140, check_paper=False, name="M7a")
    record_case(350, F(1, 10), F(3, 175), 350, 350, check_paper=False, name="M7b")
    print("== M8: i <= b dropped in depth_bound")
    record_case(2, F(1, 5), F(1, 250), 1000, 1000, check_paper=False, name="M8a")
    # exact failure of the majorant: b = 2, gamma = 4/i, c = m/i, i = 4m + 144 (36g = 1 - 4c, ci = m, gamma i = 4)
    # X = 2^m, G = 16, D = 2^(m+4), M = 2^(m+10), depth = m + 11, R = 2^(3m+144): 4D*A1*G^10 = (C1A + C1B(m+11)) 2^-74
    lo, hi = 0, 1 << 70
    while lo < hi:
        mid = (lo + hi) // 2
        if C1A + C1B * (mid + 11) > 2 ** 74:
            hi = mid
        else:
            lo = mid + 1
    print("  b=2, gamma*i=4, 4c+36gamma=1, c*i=m: the first term alone exceeds b^(-10 gamma i) iff m >= %d (i = %d)"
          % (lo, 4 * lo + 144))
    print("== M9: N >= b^((1-c+6g) i): R <= N needs r <= (1-c+6g) i; checked on the joint cases:")
    for nm in ("J144", "J300frac", "J1000", "J340frac"):
        a = CASES[nm]
        c, g, i = F(a["c"]), F(a["g"]), a["i"]
        print("  %s: r = %d <= (1-c+6g) i = %s : %s" % (nm, i - math.floor(c * i), float((1 - c + 6 * g) * i),
                                                       i - math.floor(c * i) <= (1 - c + 6 * g) * i))


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "finite"
    if mode == "finite":
        finite()
    elif mode == "mutants":
        mutants()
        mutant_records()
    elif mode == "exponent":
        print("== M6b: exponent 10 replaced by E at record parameters (joint, smallest and equality cases)")
        for nm in ("J144", "J288eq"):
            for E in (18, 19, 20):
                record_case(name=nm + "-E%d" % E, E=E, **CASES[nm])
        for E in (20, 40, 60, 62, 63):
            record_case(name="E500010-E%d" % E, E=E, **CASES["E500010"])
    elif mode == "controls":
        # the contributed check.py's finite points (read, not run), evaluated with this program's own code
        eps = F(1, 10 ** 12)
        pts = []
        for G in [F(16), F(33, 2), F(25), F(64), F(4096)]:
            pts.append((F(1), G))
            for tgt in (1 / G, 4 / G ** 3):
                n = math.ceil(2 / tgt)
                for off in (-eps, 0, eps):
                    pts.append((tgt * (n + off), G))
        for G in [16, 24, 32, 64, 512]:
            pts.append((F(4 * (2 ** G - 1), G ** 3), F(G)))
        nok = 0
        worst = [0, 0, 0]
        for X, G in pts:
            D, M, h, chk, o = scale_case(X, G)
            ok = all(chk.values()) and o["holds1"] and o["holds2"] and o["holds3"] and o["total_holds"]
            nok += ok
            for k in range(3):
                worst[k] = max(worst[k], o["rho%d" % (k + 1)][1])
            if not ok:
                print("FAIL", fmt(X), fmt(G), [k for k, v in chk.items() if not v])
        print("contributed finite points: %d, all hypotheses and all three shares and the total hold at %d" % (len(pts), nok))
        print("worst rho: %s" % [fmt(x) for x in worst])
        dt = 0
        for b in [2, 3, 4, 16, 257, 1024]:
            for i in {0, 1, b - 1, b}:
                assert (b ** i).bit_length() <= b * i + 1 <= b ** 3
                dt += 1
        print("depth tests (b^i has at most b*i+1 bits, b*i+1 <= b^3): %d, all hold" % dt)
    elif mode == "record":
        names = sys.argv[2:] or list(CASES)
        for nm in names:
            record_case(name=nm, **CASES[nm])
    print("DONE")
