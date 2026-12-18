# Referee A, PR 88 (two-lifts): own re-computation of the §2 direction rounds, the §3 phase ledger
# (all 354 cases) and the §4 progression bounds, in outward-rounded interval arithmetic
# (integers at scale 2^-PREC, every operation rounded outward; constants from exact rationals).
# Written from the text of PROOF.md, not from the contributed scripts.
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt, lcm, factorial

PREC = 160
S = 1 << PREC

def fdiv(a, b):  # floor(a/b), b>0
    return a // b
def cdiv(a, b):
    return -((-a) // b)

class I:
    __slots__ = ("lo", "hi")
    def __init__(s, lo, hi):
        assert lo <= hi, (lo, hi)
        s.lo, s.hi = lo, hi
    @staticmethod
    def q(f):  # exact rational -> enclosing interval
        f = Fr(f)
        return I(fdiv(f.numerator * S, f.denominator), cdiv(f.numerator * S, f.denominator))
    def __add__(s, o):
        if not isinstance(o, I): o = I.q(o)
        return I(s.lo + o.lo, s.hi + o.hi)
    __radd__ = __add__
    def __neg__(s): return I(-s.hi, -s.lo)
    def __sub__(s, o):
        if not isinstance(o, I): o = I.q(o)
        return I(s.lo - o.hi, s.hi - o.lo)
    def __rsub__(s, o): return I.q(o) - s
    def __mul__(s, o):
        if not isinstance(o, I): o = I.q(o)
        p = (s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi)
        return I(fdiv(min(p), S), cdiv(max(p), S))
    __rmul__ = __mul__
    def __truediv__(s, o):
        if not isinstance(o, I): o = I.q(o)
        assert o.lo > 0
        p = [(x * S, y) for x in (s.lo, s.hi) for y in (o.lo, o.hi)]
        return I(min(fdiv(a, b) for a, b in p), max(cdiv(a, b) for a, b in p))
    def __rtruediv__(s, o): return I.q(o) / s
    def sqrt(s):
        assert s.lo >= 0
        lo = isqrt(s.lo * S)
        h = isqrt(s.hi * S)
        if h * h < s.hi * S: h += 1
        return I(lo, h)
    def pos(s):  # max(0, .)
        return I(max(0, s.lo), max(0, s.hi))
    def lt(s, o):   # certainly s < o
        if not isinstance(o, I): o = I.q(o)
        return s.hi < o.lo
    def f(s, digits=9):
        return "[%.*f, %.*f]" % (digits, s.lo / S, digits, s.hi / S)
    def hull(s, o): return I(min(s.lo, o.lo), max(s.hi, o.hi))

def imin1(x):  # min(1, x) for interval x
    one = S
    return I(min(x.lo, one), min(x.hi, one))

# pi by Machin, rigorous bracket
def atan_inv(n, terms):
    return sum(Fr((-1) ** i, (2 * i + 1) * n ** (2 * i + 1)) for i in range(terms))
def pi_bracket():
    # alternating series: partial sums bracket; error after t terms < first omitted term
    t = 40
    a5 = atan_inv(5, t); e5 = Fr(1, (2 * t + 1) * 5 ** (2 * t + 1))
    a239 = atan_inv(239, t); e239 = Fr(1, (2 * t + 1) * 239 ** (2 * t + 1))
    c = 16 * a5 - 4 * a239
    err = 16 * e5 + 4 * e239
    return c - err, c + err
PLO, PHI = pi_bracket()
PI = I(fdiv(PLO.numerator * S, PLO.denominator), cdiv(PHI.numerator * S, PHI.denominator))
PI2 = PI * PI

def sin_small(y):
    # y interval within [0, 1.6]; Taylor with Lagrange remainder |y|^(2K+3)/(2K+3)!
    K = 30
    acc = I(0, 0)
    p = y
    y2 = y * y
    for k in range(K + 1):
        term = p / factorial(2 * k + 1)
        acc = acc + term if k % 2 == 0 else acc - term
        p = p * y2
    rem = (p.hi) * 1  # p = y^(2K+3)
    r = cdiv(rem, factorial(2 * K + 3))
    acc = I(acc.lo - r, acc.hi + r)
    return I(max(acc.lo, 0), min(acc.hi, S))

_sin_cache = {}
def abs_sin_pi(q):
    """|sin(pi q)| for rational q, as interval."""
    q = Fr(q) % 1
    if q > Fr(1, 2): q = 1 - q
    if q in _sin_cache: return _sin_cache[q]
    if q == 0: v = I(0, 0)
    elif q == Fr(1, 2): v = I(S, S)
    else: v = sin_small(PI * q)
    _sin_cache[q] = v
    return v

# ---------------------------------------------------------------- constants depending on M
class Ctx:
    def __init__(s, M):
        s.M = M
        s.a = Fr(1, 2) - Fr(1, M)
        s.Y0 = 2 * s.a / 3
        s.Y = 1 / (2 * PI2 * I.q(s.a * s.a))
        s.v = 1 - s.Y0
        s.T0 = Fr(M, 20) - 3
        s.sqM = I.q(M).sqrt()
        # K = sum_{l != 0} sqrt|l| Y_l, with Y_l = (1 - sinc(2al))/(pi^2 a l^2), |sinc(2al)| <= 1/(aM)
        Lk = 20000
        z = I(0, 0)
        for l in range(1, Lk + 1):
            z = z + 1 / (I.q(l) * I.q(l).sqrt())
        tl = I((2 / I.q(Lk + 1).sqrt()).lo, (2 / I.q(Lk).sqrt()).hi)
        zeta = z + tl  # zeta(3/2) enclosure
        eps = Fr(1, 1) / (s.a * M)
        fac = I.q(1 - eps).hull(I.q(1 + eps)) / (PI2 * I.q(s.a))
        s.K = 2 * fac * zeta
        s.zeta32 = zeta

    def trap(s, w, h, N0=1 << 15):
        """u = sum_{n!=0} x_n, D1 = sum sqrt|n| x_n, and x_n list (n <= 4096), for U_{w,h}."""
        key = (w, h)
        w, h = Fr(w), Fr(h)
        xs = [I.q(w)]
        u = I(0, 0); D1 = I(0, 0)
        c = 1 / (PI2 * I.q(h))
        for n in range(1, N0 + 1):
            xn = abs_sin_pi(w * n) * abs_sin_pi(h * n) * c / (n * n)
            if n <= 4096: xs.append(xn)
            u = u + 2 * xn
            D1 = D1 + 2 * xn * I.q(n).sqrt()
        tu = (2 * c / N0)
        tD = (4 * c / I.q(N0).sqrt())
        u = I(u.lo, u.hi + tu.hi)
        D1 = I(D1.lo, D1.hi + tD.hi)
        return u, D1, xs

    def CD(s, w, h, tr):
        u, D1, xs = tr
        w = Fr(w)
        C = (s.K * w + s.Y0 * D1) / s.sqM + s.sqM * (w + u) / s.T0
        D = (s.K * u + D1 * s.v) / s.sqM
        return C, D

# ---------------------------------------------------------------- §2 direction rounds
def rank5(cx, h, tr):
    """(5): 2 M^(-1/4) (b0 K + b1 v) + (32^3/(4 M^2))^(1/6) u v."""
    u, D1, xs = tr
    h = Fr(h)
    sq = [I(0, 0)] + [I.q(j).sqrt() for j in range(1, 4097)]
    z = [None] + [xs[j] * sq[j] for j in range(1, 4097)]
    def mx(vals): return I(max(v.lo for v in vals), max(v.hi for v in vals))
    t0 = 16 + 32 * ((4096 - 16) // 32)
    b0 = mx(xs[1:17]); b1 = mx(z[1:17])
    for st in range(16, t0, 32):
        b0 = b0 + 2 * mx(xs[st + 1: st + 33])
        b1 = b1 + 2 * mx(z[st + 1: st + 33])
    c = 1 / (PI2 * I.q(h))
    b0 = I(b0.lo, (b0 + 2 * c * (Fr(1, t0 * t0) + Fr(1, 32 * t0))).hi)
    # sum_{i>=0} (t0+32i)^(-3/2) <= t0^(-3/2) + 2/(32 sqrt t0)
    st0 = I.q(t0).sqrt()
    b1 = I(b1.lo, (b1 + 2 * c * (1 / (I.q(t0) * st0) + 2 / (32 * st0))).hi)
    M = cx.M
    m14 = 1 / cx.sqM.sqrt()
    # (32^3/(4M^2))^(1/6): upper bound by bisection on integers at scale S
    target = Fr(32 ** 3, 4 * M * M)
    lo, hi = 0, S
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if Fr(mid, S) ** 6 >= target: hi = mid
        else: lo = mid
    r6 = I(lo, hi)
    return 2 * m14 * (b0 * cx.K + b1 * cx.v) + r6 * u * cx.v

def directions(cx, verbose=True):
    w, h = Fr("0.07"), Fr("0.029999")
    tr = cx.trap(w, h)
    u, D1, xs = tr
    C, D = cx.CD(w, h, tr)
    W = rank5(cx, h, tr)
    a = cx.a
    origin = I.q(w * (2 * a * a - cx.Y0))
    if verbose:
        print("§2 origin", origin.f(7), "C", C.f(7), "(5)", W.f(7), "u", u.f(6), "D1", D1.f(6), "K", cx.K.f(6))
    sq = [I(0, 0)] + [I.q(k).sqrt() for k in range(1, 129)]
    tail128 = 4 * cx.Y / (3 * PI * I.q(128 ** 3).sqrt())
    cap = None
    rounds = []
    for it in range(10):
        mu = origin - C - W
        assert mu.lo > 0
        if cap is None:
            b1 = 2 * Fr(w) * cx.Y * 3 / 33 ** 2
            b2 = 2 * cx.Y * Fr(7, 5) / (PI2 * I.q(h) * 33 ** 2)
            assert b1.lt(mu) and b2.lt(mu), "L or N > 32 not excluded"
            pairs = [(L, N) for L in range(1, 33) for N in range(1, 33) if gcd(L, N) == 1]
        else:
            pairs = list(cap)
        nxt = {}
        mu2 = I.q(0) + mu * mu
        for (L, N) in pairs:
            f = [None] + [2 * cx.Y * xs[k * N] / ((L * k) ** 2) for k in range(1, 129)]
            tl = tail128 / (L * L * N)
            def mass_hi(r):
                tot = 0
                for k in range(1, 129):
                    g = gcd(k, r) if r else k
                    tot += (f[k] * sq[g]).hi
                return I(0, tot) + tl
            m0 = mass_hi(0)
            r = (m0.hi * m0.hi) // (mu.lo * mu.lo)  # floor((mass/mu)^2) upper
            if cap is not None: r = min(r, cap[L, N])
            while r:
                m = mass_hi(r)
                # (7) possible iff mass^2 >= r mu^2 (use upper mass, lower mu)
                if m.hi * m.hi >= r * mu.lo * mu.lo: break
                r -= 1
            if r: nxt[L, N] = r
        d2 = max(r * max(L, N) for (L, N), r in nxt.items())
        W6 = D * I.q(d2).sqrt()
        if W6.hi < W.hi: W = W6
        rounds.append((it + 1, mu, d2, len(nxt)))
        if verbose: print("round", it + 1, "mu", mu.f(7), "D^2", d2, "directions", len(nxt), dict(sorted(nxt.items())))
        if cap == nxt: break
        cap = nxt
    return cap

# ---------------------------------------------------------------- §3 phase ledger
def H1(num, den):
    """H_1(num/den) = 2 sin^2(pi s/2)/(pi^2 s^2), s = num/den; H_1(0) = 1/2."""
    if num == 0: return I.q(Fr(1, 2))
    sv = abs_sin_pi(Fr(num, 2 * den))
    return 2 * sv * sv * (den * den) / (PI2 * (num * num))

def phase_ledger(cx, cap, verbose=True, only=None):
    w, h = Fr("0.08499"), Fr("0.015009")
    tr = cx.trap(w, h)
    u, D1, xs = tr
    C, D = cx.CD(w, h, tr)
    M = cx.M; a = cx.a
    main = I.q(w * a * a)
    MT = Fr(M) / (2 * cx.T0)
    MT2 = MT * MT
    hcache = {}
    def Hc(n, d):
        key = (n, d)
        v = hcache.get(key)
        if v is None:
            v = H1(n, d); hcache[key] = v
        return v
    isq = {}
    def invsqrt(d):
        if d not in isq: isq[d] = 1 / I.q(d).sqrt()
        return isq[d]
    out = {}
    allcases = []
    for (L, N), b in sorted(cap.items()):
        if only and (L, N) not in only: continue
        R0 = max(64, 32 * L + 32)
        tail = cx.Y / (PI * (N * L * L * 32 * 32)) + (Fr(w) + u) * 2 / (3 * PI2 * PI2 * I.q(a * a) * (R0 - 32 * L - 1) ** 3)
        worst = None
        cases = []
        for r in range(1, b + 1):
            base = C + D * I.q(r * max(L, N)).sqrt() + tail
            for u0 in range(r):
                if gcd(u0, r) != 1: continue
                tot_lo = 0; tot_hi = 0
                for k in range(0, 33):
                    g = gcd(k, r)
                    d = r // g
                    v0 = (k * u0 % r) // g
                    wt = I.q(w) if k == 0 else 2 * xs[k * N]
                    corr = Fr(100 + 53 * k * L, 100 * M)
                    sig = 2 if d % 2 == 0 else 1
                    inner_lo = 0; inner_hi = 0
                    for j in range(-R0, R0 + 1):
                        if k == 0 and j == 0: continue
                        P = j * d + v0
                        prod = Hc(P, d) * Hc(k * L * d - P, d) + corr
                        # charge
                        y = sig * P
                        q = Fr(1)
                        if P != 0:
                            H0 = lcm(r, abs(y))
                            exc = ((L, N) == (1, 1) and H0 > 24) or ((L, N) == (1, 4) and H0 > 8) or (L, N) == (1, 9)
                            Dl = Fr(M - r * y * y * N ** 3, r * L ** 3)
                            if not exc and Dl > 0:
                                q = min(q, MT2 * sig * sig * d * d / Dl)
                        ch = invsqrt(d) * q
                        t = prod * ch
                        inner_lo += t.lo; inner_hi += t.hi
                    tt = wt * I(inner_lo, inner_hi)
                    tot_lo += tt.lo; tot_hi += tt.hi
                total = base + I(tot_lo, tot_hi)
                ratio = total / main
                cases.append((ratio, r, u0))
                allcases.append((ratio, L, N, r, u0))
        wr = max(cases, key=lambda c: c[0].hi)
        out[L, N] = (len(cases), wr)
        if verbose:
            print("L,N", L, N, "cases", len(cases), "worst r,u0", wr[1], wr[2], "ratio", wr[0].f(7), flush=True)
    return out, allcases

# ---------------------------------------------------------------- §4 progression bounds (x near +-2)
def twice(cx, verbose=True):
    M = cx.M
    res = []
    for Q in range(1, 9):
        if Q == 1:
            h, c0, rho, p = map(Fr, ("0.01", "0.03", "0.007", "0.24201"))
            B0 = I.q(8).sqrt()
        else:
            h, c0, rho, p = map(Fr, ("0.015", "0.04", "0.016", "0.16801"))
            B0 = I.q(8)
        w = Fr("0.099999") - h
        t = 8 * Q; nu = 8 * rho; f = rho / Q
        alpha = Fr(1, 10) - 2 * rho - Fr(9, M)
        ok_shape = f * M > 2 and alpha > 0 and w + h < Fr(1, 10) - Fr(5, M) and h <= w and c0 <= p
        lhs = p - c0
        rhs = max(Fr(0), 1 - alpha * t) / (2 * Q) + Fr(t, 2 * M) + nu + Fr(2, M)
        tr = cx.trap(w, h)
        u, D1, _ = tr
        trc = cx.trap(p, c0)
        vp, Kp, _ = trc
        margin = I.q(w - p / 4)
        cost = B0 / cx.sqM * (D1 * (1 - p + vp) + 2 * (w + u) * Kp) \
            + I.q(Fr(M, Q)).sqrt() * (w + u) * (1 - p + vp) / (f * M - 1)
        res.append((Q, ok_shape, lhs - rhs, margin, cost))
        if verbose:
            print("Q", Q, "shape ok", ok_shape, "p-c0-rhs", float(lhs - rhs), "margin w-p/4", margin.f(7),
                  "cost", cost.f(7), "ok", cost.lt(margin), flush=True)
    return res

if __name__ == "__main__":
    mode = sys.argv[1]
    M = int(sys.argv[2]) if len(sys.argv) > 2 else 10 ** 9
    cx = Ctx(M)
    print("M", M, "pi", I(PI.lo, PI.hi).f(12), "K", cx.K.f(9), "Y", cx.Y.f(9), flush=True)
    if mode == "scan":
        # threshold scan: §2 caps recomputed at this M, and the §3 ledger on the text's caps for (1,1) and (1,9)
        # (the two tightest rows at 10^9) plus any caps beyond the text's list
        cap = directions(cx, verbose=False)
        textcap = {(1, 1): 24, (1, 2): 16, (1, 3): 12, (1, 4): 8, (1, 5): 6, (1, 6): 4, (1, 7): 3, (1, 8): 2,
                   (1, 9): 1, (2, 1): 1}
        print("caps at M", dict(sorted(cap.items())), "same as text:", cap == textcap, flush=True)
        rows = [tuple(map(int, s.split(","))) for s in sys.argv[3].split(";")]
        out, allc = phase_ledger(cx, textcap, only=set(rows))
        sys.exit(0)
    if mode in ("dirs", "all"):
        cap = directions(cx)
        print("caps", dict(sorted(cap.items())), flush=True)
    if mode in ("twice", "all"):
        twice(cx)
    if mode in ("ledger", "all", "ledgerfixed"):
        textcap = {(1, 1): 24, (1, 2): 16, (1, 3): 12, (1, 4): 8, (1, 5): 6, (1, 6): 4, (1, 7): 3, (1, 8): 2,
                   (1, 9): 1, (2, 1): 1}
        if mode == "ledgerfixed" or mode == "ledger":
            cap = textcap
        else:
            extra = {k: v for k, v in cap.items() if textcap.get(k, 0) < v}
            print("caps beyond the text's list:", extra)
        out, allc = phase_ledger(cx, cap)
        print("total cases", len(allc))
        allc.sort(key=lambda c: -c[0].hi)
        print("ten worst:")
        for c in allc[:10]: print("  ", c[1:], c[0].f(7))
        print("all below 1:", all(c[0].hi < S for c in allc))
