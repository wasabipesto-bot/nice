"""Referee C (pr88): spaced-lifts §2 (five tent rows), §3 (projection, with the diagonal translates
for g = 3, 4), §4 (bridge: 19,720 combinations and the resonant means), §6 (the four last lines),
recomputed from the text with directed rounding (iv.py).  Own code; first.py/grid.py read, not run.
Upper bounds for costs, lower bounds for margins; '[lo, hi]' ratios use truncated sums for lo.
"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt
from decimal import Decimal as D
from iv import *

M = 10 ** 9
a = Fr(1, 2) - Fr(1, M)
A2 = const(a * a)
Y0 = const(2 * a / 3)
Y = (DN.divide(1, UP.multiply(2, UP.multiply(PI2[1], fr_hi(a * a)))),
     UP.divide(1, DN.multiply(2, DN.multiply(PI2[0], fr_lo(a * a)))))
Vv = sub((D(1), D(1)), Y0)
T0 = Fr(M, 20) - 3
UPd = {3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
STEP = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}
BOX = {3: (16, 80), 4: (16, 80), 7: (30, 100), 8: (30, 100), 9: (30, 100)}
BLK = {3: 22, 4: 16, 7: 12, 8: 10, 9: 10}


def Kbound():
    hi = D(0)
    for j in range(1, 65):
        hi = UP.add(hi, UP.divide(1, DN.multiply(j, sqrt_lo(D(j)))))
    return (D(0), UP.multiply(UP.multiply(2, Y[1]), UP.add(hi, D("0.25"))))


K = Kbound()
_coef = {}


def X(w, h):
    key = (w, h)
    if key not in _coef:
        _coef[key] = norms(w, h)
    return _coef[key]       # (u, H, x)


def tails(w, h, R):
    """u_tail, H_tail beyond R (both signs), upper"""
    u, H, x = X(w, h)
    su = sh = D(0)
    for j in range(R + 1, 4097):
        su = UP.add(su, x[j][1]); sh = UP.add(sh, UP.multiply(x[j][1], sqrt_hi(D(j))))
    tu = UP.divide(D(2), DN.multiply(PI2[0], fr_lo(h * 4096)))
    th = UP.divide(D(4), DN.multiply(PI2[0], fr_lo(h * 64)))
    return UP.add(UP.multiply(2, su), tu), UP.add(UP.multiply(2, sh), th)


def blockmax(vals, B, start, end, hh, weighted):
    """sum over positive outer blocks [start+1, start+B], ... up to end, + tail beyond (upper)"""
    s = D(0)
    i = start
    while i + B <= end:
        if weighted:
            s = UP.add(s, max(UP.multiply(vals[l][1], sqrt_hi(D(l))) for l in range(i + 1, i + B + 1)))
        else:
            s = UP.add(s, max(vals[l][1] for l in range(i + 1, i + B + 1)))
        i += B
    t = i
    if weighted:
        tl = UP.divide(fr_hi(1 + Fr(2 * t, B)), DN.multiply(PI2[0], DN.multiply(fr_lo(hh * t), sqrt_lo(D(t)))))
    else:
        tl = UP.divide(fr_hi(1 + Fr(t, B)), DN.multiply(PI2[0], fr_lo(hh * t * t)))
    return UP.add(s, tl)


# ---------------------------------------------------------------- §2
def row2(g, out):
    q0, t0 = BOX[g]
    w, h = g * Fr("0.08"), g * Fr("0.019999")
    assert w + h < g * (Fr(1, 10) - Fr(5, M))
    u, H, x = X(w, h)
    a1 = Fr(UPd[g], M)
    sa1 = sqrt_hi(fr_hi(a1))
    main = DN.divide(DN.multiply(fr_lo(w), A2[0]), D(g))
    loss = UP.multiply(fr_hi(w), UP.add(
        UP.multiply(UP.subtract(Y0[1], DN.divide(A2[0], D(g))), fr_hi(Fr(M, 2 * T0 * t0) ** 2)),
        UP.divide(fr_hi(Fr(2 * g ** 3, 3 * q0 ** 3)), DN.multiply(DN.multiply(PI2[0], PI2[0]), A2[0]))))
    S = UP.divide(sqrt_hi(fr_hi(Fr(M, g))), fr_lo(T0))
    common = UP.add(UP.multiply(sa1, UP.add(UP.multiply(K[1], fr_hi(w)), UP.multiply(Y0[1], H[1]))),
                    UP.multiply(S, UP.add(fr_hi(w), u[1])))
    slope = UP.multiply(sa1, UP.add(UP.multiply(H[1], Vv[1]), UP.multiply(K[1], u[1])))
    # (5) transposed: rank in j (address), central block 1 <= |j| <= B/2
    B = BLK[g]
    k = B // 2
    cen = D(0)
    for i in range(1, 1025):
        yi = UP.divide(Y[1], D(i * i))
        mx = max(UP.multiply(x[j][1], root_hi(D(i * i + j * j), 4)) for j in range(1, k + 1))
        cen = UP.add(cen, UP.multiply(yi, mx))
    b2 = max(x[j][1] for j in range(1, k + 1))
    # |i| > 1024: y_i <= Y/i^2, (i^2+j^2)^(1/4) <= sqrt(i) (1 + k^2/(4*1024^2)); sum_{i>1024} i^-1.5 <= 2/32
    tailc = UP.multiply(UP.multiply(UP.multiply(Y[1], b2), fr_hi(1 + Fr(k * k, 4 * 1024 * 1024))), D("0.0625"))
    cen = UP.multiply(2, UP.add(cen, tailc))
    b0 = blockmax(x, B, k, 4096, h, False)
    b1 = blockmax(x, B, k, 4096, h, True)
    A14 = root_hi(fr_hi(a1), 4)
    V3 = root_hi(fr_hi(a1 * a1 * B ** 3 / 4), 6)
    V4 = min(V3, root_hi(fr_hi(a1 ** 3 * B ** 6 / 27), 8))
    W5 = UP.add(UP.multiply(UP.multiply(2, A14), UP.add(cen, UP.multiply(2, UP.add(UP.multiply(b0, K[1]), UP.multiply(b1, Vv[1]))))),
                UP.add(UP.multiply(V4, UP.multiply(u[1], Vv[1])),
                       UP.multiply(UP.subtract(V3, V4), UP.multiply(Vv[1], UP.add(b2, UP.multiply(2, b0))))))
    out.append("S2 g=%d: main %.1f loss %.1f common %.1f (5) %.1f (ppm)" % (g, ppm(main), ppm(loss), ppm(common), ppm(W5)))
    Wc = W5
    cap = None
    J, Bk = 32, 128
    for rnd in range(1, 9):
        mu = DN.subtract(DN.subtract(DN.subtract(main, loss), common), Wc)
        assert mu > 0
        if cap is None:
            bL = UP.divide(UP.multiply(UP.multiply(2, fr_hi(w)), UP.multiply(Y[1], D(3))), D(33 * 33))
            bN = UP.divide(UP.multiply(UP.multiply(2, Y[1]), D("1.4")), DN.multiply(PI2[0], fr_lo(h * 33 * 33)))
            assert mu > bL and mu > bN
            pairs = [(L, N) for L in range(1, J + 1) for N in range(1, J + 1) if gcd(L, N) == 1]
        else:
            pairs = list(cap)
        nxt = {}
        for (L, N) in pairs:
            f = [None] + [UP.divide(UP.multiply(x[kk * N][1], Y[1]), D((kk * L) ** 2)) for kk in range(1, Bk + 1)]
            tail = UP.divide(UP.multiply(Y[1], UP.divide(D(2), D(3))),
                             DN.multiply(DN.multiply(PI[0], D(N * L * L)), DN.multiply(D(Bk), sqrt_lo(D(Bk)))))

            def Sr(r):
                s = tail
                for kk in range(1, Bk + 1):
                    s = UP.add(s, UP.multiply(f[kk], sqrt_hi(D(gcd(kk, r) if r else kk))))
                return UP.multiply(2, s)
            rmax = int(UP.power(UP.divide(Sr(0), mu), 2))
            if cap is not None:
                rmax = min(rmax, cap[(L, N)])
            r = rmax
            while r >= 1 and UP.multiply(Sr(r), Sr(r)) < DN.multiply(D(r), DN.multiply(mu, mu)):
                r -= 1
            if r >= 1:
                nxt[(L, N)] = r
        d2 = max(r * max(L, N) for (L, N), r in nxt.items())
        W4 = UP.multiply(sqrt_hi(D(d2)), slope)
        Wc = min(Wc, W4)
        if cap == nxt:
            break
        cap = nxt
    out.append("  final mu >= %.1f ppm, D^2 = %d, caps %s" % (ppm(mu), d2, sorted(cap.items())))
    return cap


# ---------------------------------------------------------------- §3
def diagonal(g, w, h, p, c, rcap, a1):
    """max over r <= rcap of 2 sqrt(a1) sum_t sqrt t max_b sum_i y_i x_{i+t} sqrt gcd(r, i-b)
    (box 1<=|i|,|j|<=64) + sqrt(a1 r)[u_t K + H_t v + v_t H + K_t u] (tails beyond 64); upper, integers at 10^-40"""
    SC = 10 ** 40
    u, H, x = X(w, h)
    v, Kc, y = X(p, c)
    R = 64
    rows = []
    for t in range(1, 2 * R + 1):
        row = []
        for i in range(-R, R + 1):
            j = i + t
            if i == 0 or j == 0 or abs(j) > R:
                continue
            val = UP.multiply(y[abs(i)][1], x[abs(j)][1])
            row.append((i, int(UP.multiply(val, SC)) + 1))
        rows.append((t, int(UP.multiply(sqrt_hi(D(t)), 10 ** 20)) + 1, row))
    ut, Ht = tails(w, h, R)
    vt, Kt = tails(p, c, R)
    tailsum = UP.add(UP.add(UP.multiply(ut, Kc[1]), UP.multiply(Ht, v[1])), UP.add(UP.multiply(vt, H[1]), UP.multiply(Kt, u[1])))
    sa1 = sqrt_hi(fr_hi(a1))
    best = None
    sg = {}
    for r in range(1, rcap + 1):
        rt = [int(UP.multiply(sqrt_hi(D(gcd(r, e))), 10 ** 20)) + 1 for e in range(r)]
        tot = 0
        for (t, st, row) in rows:
            acc = [0] * r
            for (i, vv) in row:
                acc[i % r] += vv
            mx = 0
            for b in range(r):
                s = 0
                for e in range(r):
                    if acc[e]:
                        s += acc[e] * rt[(e - b) % r]
                if s > mx:
                    mx = s
            tot += st * mx
        val = UP.divide(D(tot), D(SC) * D(10) ** 40)
        val = UP.add(UP.multiply(UP.multiply(2, sa1), val), UP.multiply(UP.multiply(sa1, sqrt_hi(D(r))), tailsum))
        if best is None or val > best[0]:
            best = (val, r)
    return best


def row3(g, cap, out):
    w, h, p, c = (g * Fr(s) for s in ("0.084999", "0.015", "0.052", "0.012"))
    A1 = (p - c) / g - Fr(1, 10 ** 6)
    assert A1 == Fr("0.039999")
    assert w + h < g * (Fr(1, 10) - Fr(5, M)) and p - c > g * (A1 + Fr(2, M)) and p + c < 1
    q1, t1 = (40, 150) if g in (3, 4) else BOX[g]
    e1 = Fr(M, t1 * T0)
    lam = DN.subtract(DN.multiply(fr_lo(A1), DN.subtract(1, UP.divide(UP.multiply(PI2[1], fr_hi(e1 * e1)), D(6)))),
                      UP.divide(UP.add(1, UP.divide(UP.multiply(PI2[1], fr_hi(e1 * e1)), D(4))), fr_lo(3 * A1 * q1 * q1)))
    u, H, x = X(w, h)
    v, Kc, y = X(p, c)
    a1 = Fr(UPd[g], M)
    sa1 = sqrt_hi(fr_hi(a1))
    S = UP.divide(sqrt_hi(fr_hi(Fr(M, g))), fr_lo(T0))
    common = UP.add(UP.multiply(sa1, UP.add(UP.multiply(H[1], fr_hi(1 - p)), UP.multiply(Kc[1], fr_hi(w)))),
                    UP.multiply(S, UP.multiply(UP.add(fr_hi(w), u[1]), UP.add(fr_hi(1 - p), v[1]))))
    common_lo = DN.add(DN.multiply(sqrt_lo(fr_lo(a1)), DN.add(DN.multiply(H[0], fr_lo(1 - p)), DN.multiply(D(0), fr_lo(w)))),
                       DN.multiply(D(0), D(1)))
    worst = None
    for (L, N), r in sorted(cap.items()):
        bmult = Fr(1)
        if L == 1:
            bmult = Fr(-((-N * (w + h)) // 1), N)
        margin = DN.multiply(lam, fr_lo(w - p * bmult))
        if g in (3, 4) and L == N == 1:
            mixed, rr = diagonal(g, w, h, p, c, r, a1)
            out.append("  diagonal g=%d worst r=%d mixed %.1f ppm" % (g, rr, ppm(mixed)))
        else:
            mixed = UP.multiply(UP.multiply(sa1, sqrt_hi(D(r * max(L, N)))), UP.add(UP.multiply(H[1], v[1]), UP.multiply(Kc[1], u[1])))
        cost = UP.add(common, mixed)
        rat = UP.divide(cost, margin)
        if worst is None or rat > worst[0]:
            worst = (rat, L, N, margin, cost)
    out.append("S3 g=%d: lambda >= %.6f; worst (L,N)=(%d,%d) margin >= %.1f cost <= %.1f ratio <= %.5f" % (
        g, float(lam), worst[1], worst[2], ppm(worst[3]), ppm(worst[4]), float(worst[0])))
    return A1, lam, worst


# ---------------------------------------------------------------- §4
def bridge(g, cap, A1, lam, out):
    q0, t0 = BOX[g]
    cnt = eq = 0
    worst = None
    for q in range(1, 41):
        for t in range(STEP[g], 151, STEP[g]):
            if q <= q0 and t <= t0:
                continue
            for (L, N), r in cap.items():
                cnt += 1
                assert UPd[g] * g * g * r * (L ** 3 * t * t + N ** 3 * g * q * q) < M, (g, q, t, L, N, r)
                if L ** 3 * t * t == N ** 3 * g * q * q:
                    eq += 1
                    lamp = DN.subtract(DN.subtract(fr_lo(A1), UP.divide(fr_hi(min(Fr(1), Fr(M, 2 * T0 * t) ** 2)), fr_lo(3 * A1 * q * q))), D("0.00001"))
                    if worst is None or lamp < worst[0]:
                        worst = (lamp, q, t, L, N)
    # the side claim Q^2/T0^2 + 2/(pi^2 A1 10^6) < 10^-5 at Q <= 40
    side = UP.add(fr_hi(Fr(40 * 40) / (T0 * T0)), UP.divide(D(2), DN.multiply(PI2[0], fr_lo(A1 * 10 ** 6))))
    assert side < D("0.00001")
    out.append("S4 g=%d: %d combinations, all with d+ g^2 r (L^3 t^2 + N^3 g Q^2) < M; %d equalities; min lambda' >= %.6f at (Q,t)=(%d,%d) (L,N)=(%d,%d); need lambda <= %.6f: %s" % (
        g, cnt, eq, float(worst[0]) if worst else 0, *(worst[1:] if worst else (0, 0, 0, 0)), float(lam), (worst is None or worst[0] >= lam)))
    return cnt, eq


# ---------------------------------------------------------------- §6
def window_f(g, q, t, w, h, p, c):
    a2 = (p - c) / g - Fr(1, 10 ** 6)
    f = min(Fr("0.049999") / q, a2 / t, (a2 - (1 - Fr("0.099999") * t) / (2 * q)) / (2 * t))
    alpha = Fr(1, 10) - 2 * q * f - Fr(9, M)
    Dd = g * (max(Fr(0), 1 - alpha * t) / (2 * q) + Fr(t, 2 * M) + t * f)
    assert f * M > 2 and alpha > 0 and Dd + Fr(2 * g, M) < p - c and p + c < 1 and w + h < g * (Fr(1, 10) - Fr(5, M))
    return f


def last(Q, d, out):
    g, t = 4, 6
    if Q == 1:
        w, h, p, c = map(Fr, ("0.25", "0.149999", "0.915", "0.035"))
    else:
        w, h, p, c = map(Fr, ("0.39", "0.009999", "0.335", "0.01"))
    f = window_f(g, Q, t, w, h, p, c)
    Tm = f * M - 1
    S = UP.divide(sqrt_hi(fr_hi(Fr(M, Q * d))), sqrt_lo(fr_lo(Tm * Tm)))
    b = UP.divide(D(1), DN.multiply(4, sqrt_lo(fr_lo(Tm))))
    a1 = Fr(Q * Q * d, M)
    A = root_hi(fr_hi(a1), 4)
    Asq = sqrt_hi(fr_hi(a1))            # A^2 = sqrt(a1)
    u, H, x = X(w, h)
    v, Kc, y = X(p, c)
    W_ = fr_hi(w)
    one_p = fr_hi(1 - p)
    base = UP.multiply(S, UP.subtract(UP.multiply(UP.add(W_, u[1]), UP.add(one_p, v[1])), DN.multiply(fr_lo(w), fr_lo(1 - p))))
    if Q == 3:
        assert UP.add(b, UP.multiply(UP.multiply(2, Asq), D(8))) <= S
        ut, Ht = tails(w, h, 64)
        vt, Kt = tails(p, c, 64)
        cost = UP.add(base, UP.multiply(Asq, UP.add(UP.multiply(Ht, UP.add(one_p, v[1])), UP.multiply(Kt, UP.add(W_, u[1])))))
        margin = fr_lo(w - p)
        out.append("S6 Q=3 d=%d: margin %.1f cost <= %.1f ratio <= %.5f (S=%.1f ppm, b=%.1f ppm)" % (
            d, ppm(margin), ppm(cost), float(UP.divide(cost, margin)), ppm(S), ppm(b)))
        return
    # Q = 1
    B = 18
    k = B // 2
    V3 = root_hi(fr_hi(Fr(d * d * B ** 3, 4 * M * M)), 6)
    S1 = max(S, UP.add(V3, b))
    assert UP.add(b, UP.multiply(64, Asq)) <= S
    cost = UP.add(base, UP.multiply(UP.subtract(S1, S), UP.multiply(u[1], v[1])))
    ut, Ht = tails(w, h, 4096)
    vt, Kt = tails(p, c, 4096)
    cost = UP.add(cost, UP.multiply(Asq, UP.add(UP.multiply(Ht, one_p), UP.multiply(Kt, W_))))
    # leaders: finite part |j| <= 256, cell blocks: central 1..9, then [10..27], ... up to I = 9 + 16*18
    I = k + 16 * B
    blocks = [range(1, k + 1)] + [range(s, s + B) for s in range(k + 1, I + 1, B)]
    assert blocks[-1][-1] == I
    lead = D(0)
    for j in range(1, 257):
        tot = D(0)
        for bi, blk in enumerate(blocks):
            mx = D(0)
            for i in blk:
                e = UP.subtract(UP.add(UP.multiply(A, root_hi(D(i * i + j * j), 4)), b), S1)
                if e > 0:
                    mx = max(mx, UP.multiply(y[i][1], e))
            tot = UP.add(tot, mx if bi == 0 else UP.multiply(2, mx))
        lead = UP.add(lead, UP.multiply(UP.multiply(4, x[j][1]), tot))   # 2 leaders x 2 signs of j
    # blocks beyond I, any j: 4A (H b0 + u b1) with b0, b1 block tails of the cell coefficients
    b0t = UP.divide(fr_hi(1 + Fr(I, B)), DN.multiply(PI2[0], fr_lo(c * I * I)))
    b1t = UP.divide(fr_hi(1 + Fr(2 * I, B)), DN.multiply(PI2[0], DN.multiply(fr_lo(c * I), sqrt_lo(D(I)))))
    lead = UP.add(lead, UP.multiply(UP.multiply(4, A), UP.add(UP.multiply(H[1], b0t), UP.multiply(u[1], b1t))))
    # |j| > 256 against the finite blocks (both signs and centre): 2A (H_t b0' + u_t b1')
    b0p = b1p = D(0)
    for bi, blk in enumerate(blocks):
        m0 = max(y[i][1] for i in blk)
        m1 = max(UP.multiply(y[i][1], sqrt_hi(D(i))) for i in blk)
        mul_ = 1 if bi == 0 else 2
        b0p = UP.add(b0p, UP.multiply(mul_, m0)); b1p = UP.add(b1p, UP.multiply(mul_, m1))
    u256, H256 = tails(w, h, 256)
    lead = UP.add(lead, UP.multiply(UP.multiply(2, A), UP.add(UP.multiply(H256, b0p), UP.multiply(u256, b1p))))
    cost = UP.add(cost, lead)
    margin = DN.multiply(fr_lo(w), fr_lo(1 - p))
    mu = DN.subtract(margin, cost)
    out.append("S6 Q=1 d=%d: margin %.1f cost <= %.1f ratio <= %.5f mu >= %.1f ppm" % (d, ppm(margin), ppm(cost), float(UP.divide(cost, margin)), ppm(mu)))
    assert mu > 0
    # (12) directions with sqrt k (no gcd), L, N <= 64; larger: 10/(3 pi^3 min(h,c) 65^2)
    big = UP.divide(D(10), DN.multiply(D(3), DN.multiply(DN.multiply(PI2[0], PI[0]), fr_lo(min(h, c) * 65 * 65))))
    assert mu > big
    worst = 0
    surv = 0
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) != 1:
                continue
            s = D(0)
            for kk in range(1, 65):
                s = UP.add(s, UP.multiply(sqrt_hi(D(kk)), UP.multiply(x[kk * N][1], y[kk * L][1])))
            tl = UP.divide(D(4), DN.multiply(DN.multiply(D(5), DN.multiply(PI2[0], PI2[0])), DN.multiply(fr_lo(h * c * (L * N) ** 2), D(64 ** 2 * 8))))
            s = UP.multiply(2, UP.add(s, tl))
            r = int(UP.power(UP.divide(s, mu), 2))
            if r >= 1:
                surv += 1
                assert 36 * L ** 3 != 4 * N ** 3
                worst = max(worst, d * 16 * r * (36 * L ** 3 + 4 * N ** 3))
    out.append("   %d directions survive (12); largest d*16*r*(36L^3+4N^3) = %d < M: %s" % (surv, worst, worst < M))


if __name__ == "__main__":
    out = []
    caps = {}
    for g in (3, 4, 7, 8, 9):
        caps[g] = row2(g, out)
        print("\n".join(out)); out.clear(); sys.stdout.flush()
    for d in (4, 8):
        for Q in (3, 1):
            last(Q, d, out)
            print("\n".join(out)); out.clear(); sys.stdout.flush()
    tot = 0
    for g in (3, 4, 7, 8, 9):
        A1, lam, worst = row3(g, caps[g], out)
        if g in (3, 4):
            tot += bridge(g, caps[g], A1, lam, out)[0]
        print("\n".join(out)); out.clear(); sys.stdout.flush()
    print("bridge combinations", tot)
