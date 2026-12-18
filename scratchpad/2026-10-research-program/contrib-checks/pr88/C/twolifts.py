"""Referee C (pr88): the ledger of two-lifts §§2-4 at M = 10^9, recomputed from the text
in directed-rounding arithmetic (iv.py).  Own code; the contributed check.py was read, not run.

Output: every number as (lower, upper); ratios as intervals [truncated sums, rigorous tails].
"""
import sys
from fractions import Fraction as Fr
from math import gcd
from decimal import Decimal as D
from iv import *

M = 10 ** 9
a = Fr(1, 2) - Fr(1, M)
A = const(a)
Y0 = const(2 * a / 3)
Y = (DN.divide(1, UP.multiply(2, UP.multiply(PI2[1], fr_hi(a * a)))),
     UP.divide(1, DN.multiply(2, DN.multiply(PI2[0], fr_lo(a * a)))))
V = sub((D(1), D(1)), Y0)          # sum_{l != 0} Y_l = 1 - Y0 exactly
T0 = Fr(M, 20) - 3
sqM = (sqrt_lo(D(M)), sqrt_hi(D(M)))
M14 = (root_lo(D(M), 4), root_hi(D(M), 4))


def Ksum():
    # K = sum_{l != 0} sqrt|l| Y_l, bounded as in the text by 2Y (sum_{j<=64} j^-1.5 + 1/4)
    lo = hi = D(0)
    for j in range(1, 65):
        s = isqrt_pair(j)
        hi = UP.add(hi, UP.divide(1, DN.multiply(j, s[0])))
        lo = DN.add(lo, DN.divide(1, UP.multiply(j, s[1])))
    hi = UP.add(hi, D("0.25"))
    # lower bound for the TRUE K: exact Y_l for l <= 64 (Y_l >= (1-|sinc|)/(pi^2 a l^2))
    klo = D(0)
    for l in range(1, 65):
        s = abs_sin_pi(2 * a * l)        # |sin(2 pi a l)|
        sinc_hi = UP.divide(s[1], DN.multiply(DN.multiply(2, PI[0]), fr_lo(a * l)))
        yl = DN.divide(DN.subtract(1, sinc_hi), UP.multiply(PI2[1], fr_hi(a * l * l)))
        klo = DN.add(klo, DN.multiply(yl, isqrt_pair(l)[0]))
    return DN.multiply(2, klo), UP.multiply(UP.multiply(2, Y[1]), hi)


K = Ksum()


def common(w, h, x=None):
    (u, D1, x) = norms(w, h, x=x)
    W = const(w)
    C = add(div(add(mul(K, W), mul(Y0, D1)), sqM), div(mul(sqM, add(W, u)), const(T0)))
    slope = div(add(mul(K, u), mul(D1, V)), sqM)        # (6) = D * slope
    return C, slope, u, D1, x


def rank5(w, h, x, u):
    """(5): 2 M^-1/4 (b0 K + b1 v) + (32^3/(4M^2))^(1/6) u v, blocks 1..16, 17..48, ... to 4096 + tails"""
    hh = Fr(h)
    blocks = [(1, 16)]
    s = 17
    while s + 31 <= 4096:
        blocks.append((s, s + 31)); s += 32
    t0 = blocks[-1][1]
    b0 = [D(0), D(0)]; b1 = [D(0), D(0)]
    for (p, q) in blocks:
        b0[0] = DN.add(b0[0], max(x[j][0] for j in range(p, q + 1)))
        b0[1] = UP.add(b0[1], max(x[j][1] for j in range(p, q + 1)))
        b1[0] = DN.add(b1[0], max(DN.multiply(x[j][0], isqrt_pair(j)[0]) for j in range(p, q + 1)))
        b1[1] = UP.add(b1[1], max(UP.multiply(x[j][1], isqrt_pair(j)[1]) for j in range(p, q + 1)))
    # tails: blocks starting beyond t0: max <= 1/(pi^2 h t^2) at t >= t0, sum <= (1 + t0/32)/(pi^2 h t0^2)
    tb0 = UP.divide(fr_hi(1 + Fr(t0, 32)), DN.multiply(PI2[0], fr_lo(hh * t0 * t0)))
    tb1 = UP.divide(fr_hi(1 + Fr(2 * t0, 32)), DN.multiply(PI2[0], DN.multiply(fr_lo(hh * t0), sqrt_lo(D(t0)))))
    b0 = (DN.multiply(2, b0[0]), UP.multiply(2, UP.add(b0[1], tb0)))
    b1 = (DN.multiply(2, b1[0]), UP.multiply(2, UP.add(b1[1], tb1)))
    lead = div(mul((D(2), D(2)), add(mul(b0, K), mul(b1, V))), M14)
    r3 = (root_lo(fr_lo(Fr(32 ** 3, 4 * M * M)), 6), root_hi(fr_hi(Fr(32 ** 3, 4 * M * M)), 6))
    return add(lead, mul(r3, mul(u, V))), b0, b1


def directions(out):
    w, h = Fr("0.07"), Fr("0.029999")
    C, slope, u, D1, x = common(w, h)
    W5, b0, b1 = rank5(w, h, x, u)
    origin = mul(const(w), sub(const(2 * a * a), Y0))
    out.append("S2 w=.07 h=.029999: origin %s  C %s  (5) %s  u %s D1 %s K %s (ppm lo/hi)" % (
        tuple(round(ppm(t), 1) for t in origin), tuple(round(ppm(t), 1) for t in C),
        tuple(round(ppm(t), 1) for t in W5), [float(t) for t in u], [float(t) for t in D1], [float(t) for t in K]))
    J, B = 32, 128
    mu_hi = UP.subtract(UP.subtract(origin[1], C[0]), W5[0])
    Wcur = W5
    # L > 32 or N > 32
    cap = None
    for rnd in range(1, 8):
        mu = DN.subtract(DN.subtract(origin[0], C[1]), Wcur[1])      # lower bound of mu
        assert mu > 0
        if cap is None:
            bL = UP.divide(UP.multiply(UP.multiply(2, fr_hi(w)), UP.multiply(Y[1], D(3))), D(33 * 33))
            bN = UP.divide(UP.multiply(UP.multiply(2, Y[1]), D("1.4")), DN.multiply(PI2[0], fr_lo(h * 33 * 33)))
            assert mu > bL and mu > bN, (mu, bL, bN)
            pairs = [(L, N) for L in range(1, J + 1) for N in range(1, J + 1) if gcd(L, N) == 1]
        else:
            pairs = list(cap)
        nxt = {}
        for (L, N) in pairs:
            # S(r) = sum_k sqrt(gcd(k,r)) x_{kN} Y/(kL)^2 + tail; tail sqrt(k) x_{kN} <= 1/(pi N sqrt k)
            f = [None] + [UP.divide(UP.multiply(x[k * N][1], Y[1]), D((k * L) ** 2)) for k in range(1, B + 1)]
            tail = UP.divide(UP.multiply(Y[1], UP.divide(D(2), D(3))),
                             DN.multiply(DN.multiply(PI[0], D(N * L * L)), DN.multiply(D(B), sqrt_lo(D(B)))))

            def S(r):
                s = tail
                for k in range(1, B + 1):
                    gk = gcd(k, r) if r else k
                    s = UP.add(s, UP.multiply(f[k], sqrt_hi(D(gk))))
                return UP.multiply(2, s)
            s0 = S(0)
            rmax = int(UP.power(UP.divide(s0, mu), 2))
            if cap is not None:
                rmax = min(rmax, cap[(L, N)])
            r = rmax
            while r >= 1 and UP.multiply(S(r), S(r)) < DN.multiply(D(r), DN.multiply(mu, mu)):
                r -= 1
            if r >= 1:
                nxt[(L, N)] = r
        d2 = max(r * max(L, N) for (L, N), r in nxt.items())
        W6 = mul(isqrt_pair(d2), slope)
        if W6[1] < Wcur[1]:
            Wcur = W6
        out.append("round %d: mu >= %.1f ppm, D^2 = %d, %d directions %s" % (rnd, ppm(mu), d2, len(nxt), sorted(nxt.items())))
        if cap == nxt:
            break
        cap = nxt
    return cap


def H1sq_parts(P, d):
    """H_1(P/d) = 2 sin^2(pi P/(2d)) / (pi^2 (P/d)^2), H_1(0) = 1/2; as (lo, hi)"""
    if P == 0:
        return (D("0.5"), D("0.5"))
    s = abs_sin_pi(Fr(P, 2 * d))
    num = mul((D(2), D(2)), mul(s, s))
    return div(num, mul(PI2, const(Fr(P * P, d * d))))


_hcache = {}


def H1(P, d):
    key = (P, d)
    if key not in _hcache:
        _hcache[key] = H1sq_parts(P, d)
    return _hcache[key]


def lcm(a, b):
    return a * b // gcd(a, b)


def charge(P, d, r, L, N):
    """(1/sqrt d) * min(1, (M/(2T0))^2 sigma^2 d^2 / Delta) or full cost; as (lo, hi)"""
    sig = 2 if d % 2 == 0 else 1
    y = sig * P
    H0 = lcm(r, abs(y)) if y else r
    exceptional = ((L, N) == (1, 1) and H0 > 24) or ((L, N) == (1, 4) and H0 > 8) or (L, N) == (1, 9)
    q = Fr(1)
    if P != 0 and not exceptional:
        Delta = Fr(M - r * y * y * N ** 3, r * L ** 3)
        if Delta > 0:
            q = min(q, Fr(M, 2 * T0) ** 2 * sig * sig * d * d / Delta)
    sd = isqrt_pair(d)
    return DN.divide(fr_lo(q), sd[1]), UP.divide(fr_hi(q), sd[0])


def phases(cap, out):
    w, h = Fr("0.08499"), Fr("0.015009")
    C, slope, u, D1, x = common(w, h)
    main = mul(const(w), mul(A, A))
    out.append("S3 w=.08499 h=.015009: main %s C %s slope %s u %s" % (
        tuple(round(ppm(t), 1) for t in main), tuple(round(ppm(t), 1) for t in C),
        tuple(float(t) for t in slope), tuple(float(t) for t in u)))
    J = 32
    allres = []
    total_cases = 0
    for (L, N), b in sorted(cap.items()):
        R0 = max(64, 32 * L + 32)
        tailk = UP.divide(Y[1], DN.multiply(PI[0], D(N * L * L * J * J)))
        tailj = UP.divide(UP.multiply(UP.add(fr_hi(w), u[1]), D(2)),
                          DN.multiply(DN.multiply(D(3), DN.multiply(PI2[0], PI2[0])),
                                      DN.multiply(fr_lo(a * a), D((R0 - J * L - 1) ** 3))))
        worst = None
        ncase = 0
        for r in range(1, b + 1):
            units = [u0 for u0 in range(r) if gcd(u0, r) == 1]
            for u0 in units:
                ncase += 1
                lo = hi = D(0)
                for k in range(0, J + 1):
                    g = gcd(k, r)
                    d = r // g
                    v0 = ((k * u0) % r) // g
                    wk = const(w) if k == 0 else (DN.multiply(2, x[k * N][0]), UP.multiply(2, x[k * N][1]))
                    corr = fr_hi(Fr(100 + 53 * k * L, 100 * M))
                    ilo = ihi = D(0)
                    for j in range(-R0, R0 + 1):
                        if k == 0 and j == 0:
                            continue
                        P = j * d + v0
                        h1 = H1(P, d)
                        h2 = H1(k * L * d - P, d)
                        pr = mul(h1, h2)
                        ch = charge(P, d, r, L, N)
                        ilo = DN.add(ilo, DN.multiply(pr[0], ch[0]))       # lower: no correction
                        ihi = UP.add(ihi, UP.multiply(UP.add(pr[1], corr), ch[1]))
                    lo = DN.add(lo, DN.multiply(wk[0], ilo))
                    hi = UP.add(hi, UP.multiply(wk[1], ihi))
                dd = isqrt_pair(r * max(L, N))
                cost_hi = UP.add(UP.add(UP.add(UP.add(C[1], UP.multiply(dd[1], slope[1])), tailk), tailj), hi)
                cost_lo = DN.add(DN.add(C[0], DN.multiply(dd[0], slope[0])), lo)
                rat = (DN.divide(cost_lo, main[1]), UP.divide(cost_hi, main[0]))
                if worst is None or rat[1] > worst[0][1]:
                    worst = (rat, r, u0)
        total_cases += ncase
        allres.append(((L, N), ncase, worst))
        out.append("(L,N)=%s cases %d worst r=%d u0=%d ratio [%.6f, %.6f]" % (
            (L, N), ncase, worst[1], worst[2], float(worst[0][0]), float(worst[0][1])))
        sys.stdout.flush()
    out.append("phase cases total %d" % total_cases)
    return allres


def twice(out):
    res = []
    for Q in range(1, 9):
        if Q == 1:
            h, c0, rho, p = map(Fr, ("0.01", "0.03", "0.007", "0.24201"))
            B0 = isqrt_pair(8)
        else:
            h, c0, rho, p = map(Fr, ("0.015", "0.04", "0.016", "0.16801"))
            B0 = (D(8), D(8))
        w = Fr("0.099999") - h
        t = 8 * Q
        nu = 8 * rho
        f = rho / Q
        alpha = Fr(1, 10) - 2 * rho - Fr(9, M)
        assert f * M > 2 and alpha > 0 and w + h < Fr(1, 10) - Fr(5, M)
        plateau_need = max(Fr(0), 1 - alpha * t) / (2 * Q) + Fr(t, 2 * M) + nu + Fr(2, M)
        slack = (p - c0) - plateau_need
        assert slack > 0
        u, D1, _ = norms(w, h)
        v2, K2, _ = norms(p, c0)
        oneminus = add(const(1 - p), v2)
        b = mul(B0, add(mul(D1, oneminus), mul((D(2), D(2)), mul(add(const(w), u), K2))))
        b = div(b, sqM)
        sq = (sqrt_lo(fr_lo(Fr(M, Q))), sqrt_hi(fr_hi(Fr(M, Q))))
        b2 = div(mul(sq, mul(add(const(w), u), oneminus)), const(f * M - 1))
        cost = add(b, b2)
        margin = w - p / 4
        res.append((Q, float(slack), float(margin), float(cost[0]), float(cost[1])))
        out.append("twice Q=%d plateau slack %.3e  margin w-p/4 = %.6f  cost in [%.6f, %.6f]  ratio <= %.4f" % (
            Q, float(slack), float(margin), float(cost[0]), float(cost[1]), float(cost[1]) / float(margin)))
    return res


if __name__ == "__main__":
    out = []
    cap = directions(out)
    print("\n".join(out)); out.clear(); sys.stdout.flush()
    twice(out)
    print("\n".join(out)); out.clear(); sys.stdout.flush()
    assert 2048 * (24 ** 2 + 2) ** 2 <= M
    if len(sys.argv) > 1 and sys.argv[1] == "author":
        cap = {(1, 1): 24, (1, 2): 16, (1, 3): 12, (1, 4): 8, (1, 5): 6, (1, 6): 4, (1, 7): 3, (1, 8): 2, (1, 9): 1, (2, 1): 1}
    res = phases(cap, out)
    print("\n".join(out))
