# Independent recomputation of the section-5 ledger of nonunit-box/PROOF.md (record C12.66, PR 96).
# Derived from PROOF.md sections 1-5 only. Fixed-point interval arithmetic of iv.py, outward rounding.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import gcd
from iv import (SC, PI, frac, add, sub, mul, div, mulq, pos, imin, sqrt, root, rootq, log2q,
                sin_pi_abs, show, fdiv, cdiv)

M = 16_000_000
MESH = False
ROWS = [(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)]
I = J = 64
JMAX = 4096
ZERO = (0, 0)


def isum(xs):
    lo = hi = 0
    for a in xs:
        lo += a[0]
        hi += a[1]
    return (lo, hi)


def imaxl(xs):
    return (max(a[0] for a in xs), max(a[1] for a in xs))


def primes_upto(n):
    s = bytearray([1]) * (n + 1)
    s[0] = s[1] = 0
    for p in range(2, int(n ** .5) + 1):
        if s[p]:
            s[p * p::p] = bytearray(len(s[p * p::p]))
    return [p for p in range(n + 1) if s[p]]


def sin_mesh(t):
    # looser variant: reflect to [0,1/2], round up to the 1/10000 mesh, 1 at the endpoint
    t = F(t)
    f = t - (t.numerator // t.denominator)
    tp = min(f, 1 - f)
    tp = F(-((-tp.numerator * 10000) // tp.denominator), 10000)
    if tp >= F(1, 2):
        return frac(1)
    return sin_pi_abs(tp)


def row(g, d, out):
    w = F(76 * g, 1000)
    h = F(23999 * g, 10 ** 6)
    a = F(1, 2) - F(1, M)
    T0 = F(M, 20) - 3
    Z0 = F(M, d)
    y0 = 2 * a / 3
    pi2 = mul(PI, PI)
    pi4 = mul(pi2, pi2)
    Y = div(frac(1), mulq(pi2, 2 * a * a))            # 1/(2 pi^2 a^2)
    Ch = div(frac(1), mulq(pi2, h))                   # 1/(pi^2 h)
    wI = frac(w)
    y0I = frac(y0)

    # address coefficients x_j, j = 1..4096 (x_0 = w)
    x = [None] * (JMAX + 1)
    x[0] = wI
    for j in range(1, JMAX + 1):
        s1 = sin_mesh(w * j) if MESH else sin_pi_abs(w * j)
        s2 = sin_mesh(h * j) if MESH else sin_pi_abs(h * j)
        x[j] = div(mul(s1, s2), mulq(pi2, h * j * j))

    def yv(i):  # y_i <= Y/i^2 (i != 0)
        return mulq(Y, F(1, i * i))

    S = div(rootq(Z0, 2), frac(T0))                   # sqrt(Z0)/T0
    b0 = div(frac(1), mulq(rootq(T0, 2), 4))          # 1/(4 sqrt T0)
    s = sub(S, b0)
    assert s[0] > 0
    A = div(frac(1), rootq(Z0, 4))                    # Z0^(-1/4)

    main = frac(w * a * a / g)
    loss = mulq(add(frac((y0 - a * a / g) * (F(M) / (600 * T0)) ** 2),
                    div(frac(2 * F(g) ** 3), mulq(pi4, 3 * a * a * 64 ** 3))), w)

    u = add(mulq(isum(x[1:]), 2), mulq(Ch, F(2, 4096)))
    sqrtj = [None] + [rootq(j, 2) for j in range(1, JMAX + 1)]
    H = add(mulq(isum(mul(sqrtj[j], x[j]) for j in range(1, JMAX + 1)), 2), mulq(Ch, F(4, 64)))
    base = mul(S, add(frac(w - w * y0), u))

    # axes
    ax1 = isum(mul(x[j], pos(sub(rootq(F(j) / Z0, 2), s))) for j in range(1, JMAX + 1))
    ax2 = isum(mul(yv(i), pos(sub(rootq(F(i) / Z0, 2), s))) for i in range(1, JMAX + 1))
    axtail = div(mulq(add(mulq(Ch, y0), mulq(Y, w)), 4), mulq(rootq(Z0, 2), 64))
    axis = add(mulq(add(mulq(ax1, y0), mulq(ax2, w)), 2), axtail)

    eq1 = sub(sub(sub(main, loss), base), axis)

    # ---- section 2: price of primitive directions in the box ----
    l2Z0 = log2q(Z0)
    sqk = [None] + [rootq(F(k) / Z0, 2) for k in range(1, 65)]
    rk = [None] + [rootq(k, 2) for k in range(1, 65)]
    dirs = {}   # (L,N) -> dict
    for L in range(1, I + 1):
        for N in range(1, J + 1):
            if gcd(L, N) != 1:
                continue
            K = min(I // L, J // N)
            cP = mul(A, rootq(L * L + N * N, 4))
            U = mulq(log2q(Z0 * (L * L + N * N)), F(1, 2))
            B = ZERO
            E = ZERO
            for k in range(1, K + 1):
                wt = mulq(mul(x[k * N], yv(k * L)), 2)
                B = add(B, mul(wt, pos(sub(sqk[k], s))))
                E = add(E, mul(wt, pos(sub(mul(rk[k], cP), s))))
            Cl = max(E[0] - B[1], 0)
            Ch_ = max(E[1] - B[0], 0)
            C = (fdiv(Cl * SC, U[1]), cdiv(Ch_ * SC, U[0]))
            dirs[(L, N)] = dict(K=K, cP=cP, B=B, E=E, C=C)
    sumB = mulq(isum(v['B'] for v in dirs.values()), 2)    # both signs of n
    maxC = imaxl([v['C'] for v in dirs.values()])

    # ---- section 3: joint prime-power bound ----
    Hq = []  # (q, p, interval)
    for p in primes_upto(2 * I * J):
        if p == 5:
            continue
        q = p
        while q <= 2 * I * J:
            lo_cls = {}
            hi_cls = {}
            for (L, N), v in dirs.items():
                if L % p == 0 or N % p == 0:
                    continue
                for n in (N, -N):
                    c = (-L * pow(n, -1, q)) % q
                    lo_cls[c] = lo_cls.get(c, 0) + v['C'][0]
                    hi_cls[c] = hi_cls.get(c, 0) + v['C'][1]
            if hi_cls:
                Hq.append((q, p, (max(lo_cls.values()), max(hi_cls.values()))))
            q *= p
    l2p = {}

    def joint_at(theta):
        tot = add(sumB, mul(theta, l2Z0))
        for q, p, hv in Hq:
            ex = pos(sub(hv, theta))
            if ex[1] == 0:
                continue
            if p not in l2p:
                l2p[p] = log2q(p)
            tot = add(tot, mul(ex, l2p[p]))
        return tot

    cands = [maxC] + [hv for q, p, hv in Hq if hv[1] > maxC[0]]
    best = None
    bestth = None
    for th in cands:
        th = (max(th[0], maxC[0]), max(th[1], maxC[1]))
        jv = joint_at(th)
        if best is None or jv[1] < best[1]:
            bestth = th
            best_hi_val = jv
        best = jv if best is None else imin(best, jv)
    joint = best

    # ---- section 4: tails outside the box ----
    v_ = frac(1 - y0)
    Kk = mulq(add(isum(rootq(F(1, i ** 3), 2) for i in range(1, 65)), frac(F(2, 8))), 1)
    Kk = mul(mulq(Y, 2), Kk)
    vprime = mulq(Y, F(2, 64))
    uprime = add(mulq(isum(x[65:]), 2), mulq(Ch, F(2, 4096)))

    def side(blk_max, blk_max_w, weightA_1, weightA_2, rest_mass, other_mass, B):
        rate = rootq(F(B ** 3) / (4 * Z0 * Z0), 6)
        return add(mulq(A_mul(add(mul(blk_max, weightA_1), mul(blk_max_w, weightA_2))), 2),
                   mul(rate, mul(rest_mass, other_mass)))

    def A_mul(t):
        return mul(A, t)

    sides = {}
    for B in (32, 64):
        # x-blocks for |j| > 64
        Ux = ZERO
        Vx = ZERO
        Uy = ZERO
        Vy = ZERO
        for st in range(65, JMAX + 1, B):
            blk = range(st, st + B)
            Ux = add(Ux, imaxl([x[j] for j in blk]))
            Vx = add(Vx, imaxl([mul(sqrtj[j], x[j]) for j in blk]))
            Uy = add(Uy, yv(st))                             # max of Y/i^2 at block start
            Vy = add(Vy, div(Y, mulq(sqrtj[st], st)))                # Y/st^(3/2)
        Ux = add(mulq(Ux, 2), mulq(Ch, 2 * (F(1, 4096 ** 2) + F(1, 4096 * B))))
        Vx = add(mulq(Vx, 2), mulq(Ch, 2 * (F(1, 4096 * 64) + F(2, 64 * B))))
        Uy = add(mulq(Uy, 2), mulq(Y, 2 * (F(1, 4096 ** 2) + F(1, 4096 * B))))
        Vy = add(mulq(Vy, 2), mulq(Y, 2 * (F(1, 4096 * 64) + F(2, 64 * B))))
        sides[B] = (side(Ux, Vx, Kk, v_, uprime, v_, B),
                    side(Uy, Vy, H, u, vprime, u, B))
    side1 = imin(sides[32][0], sides[64][0])
    side2 = imin(sides[32][1], sides[64][1])
    tail = add(side1, side2)

    mu = sub(sub(eq1, joint), tail)
    out.update(main=main, loss=loss, base=base, axis=axis, tail=tail, joint=joint, mu=mu,
               S=S, s=s, A=A, u=u, H=H, K=Kk, side1=side1, side2=side2, maxC=maxC, theta=bestth,
               side_choice={B: (sides[B][0], sides[B][1]) for B in sides}, nHq=len(Hq))

    # ---- caps from (4) ----
    if mu[0] <= 0 or os.environ.get('NOCAPS') == '1':
        out['caps'] = None
        return
    mulo = mu[0]
    # exclusions for L > 64 or N > 64
    zeta2 = F(1645, 1000)   # >= pi^2/6 = 1.64493...
    zeta4 = F(10824, 10000)  # >= pi^4/90 = 1.082323...
    exL = mulq(mul(wI, Y), 2 * zeta2 / 65 ** 2)
    exN = mulq(mul(Y, Ch), 2 * zeta4 / 65 ** 2)
    out['exL'] = exL
    out['exN'] = exN
    assert exL[1] < mulo and exN[1] < mulo, "exclusion beyond 64 fails"
    caps = {}
    caps_robust = {}
    sqrt_cache = {}

    def sq_hi(gg, r):
        key = (gg, r)
        if key not in sqrt_cache:
            sqrt_cache[key] = rootq(F(gg, r), 2)
        return sqrt_cache[key]

    for (L, N), v in dirs.items():
        K = v['K']
        cP = v['cP']
        W = [None] + [mulq(mul(x[k * N], yv(k * L)), 2) for k in range(1, 65)]
        sub_ = [None] + [mul(rk[k], cP) if k <= K else ZERO for k in range(1, 65)]
        tailc = div(mulq(Y, 4), mulq(PI, 3 * L * L * N * 64 * 8))   # times 1/sqrt(r)
        # crude screen: sum W_k + tail >= mu needed for any r
        crude = add(isum(W[1:]), tailc)
        if crude[1] < mulo:
            continue
        rmax = 0
        while d * (rmax + 1) ** 2 * (L * L + N * N) < M:
            rmax += 1
        cap = None
        capr = None
        for r in range(rmax, 0, -1):
            tot_hi = 0
            tot_lo = 0
            for k in range(1, 65):
                gk = gcd(k, r)
                al = sq_hi(gk, r)
                if k <= K:
                    t_hi = al[1] - sub_[k][0]
                    t_lo = al[0] - sub_[k][1]
                else:
                    t_hi, t_lo = al[1], al[0]
                if t_hi > 0:
                    tot_hi += cdiv(W[k][1] * t_hi, SC)
                if t_lo > 0:
                    tot_lo += fdiv(W[k][0] * t_lo, SC)
            rr = sq_hi(1, r)
            tot_hi += cdiv(tailc[1] * rr[1], SC)
            tot_lo += fdiv(tailc[0] * rr[0], SC)
            if cap is None and tot_hi >= mulo:
                cap = r
            if capr is None and tot_lo >= mu[1]:
                capr = r
            if cap is not None and capr is not None:
                break
        if cap is not None:
            caps[(L, N)] = cap
            caps_robust[(L, N)] = capr
    out['caps'] = caps
    out['caps_robust'] = caps_robust


def main():
    global M, MESH
    args = sys.argv[1:]
    for t in list(args):
        if t.startswith('M='):
            M = int(t[2:]); args.remove(t)
        if t == 'mesh':
            MESH = True; args.remove(t)
    print("M =", M, " mesh-rounded sines (looser variant):", MESH)
    which = [int(t) for t in args] if args else range(len(ROWS))
    for idx in which:
        g, d = ROWS[idx]
        out = {}
        row(g, d, out)
        print("ROW g=%d d=%d" % (g, d))
        for k in ('main', 'loss', 'base', 'axis', 'tail', 'side1', 'side2', 'joint', 'mu', 'S', 's', 'A',
                  'u', 'H', 'K', 'maxC', 'theta'):
            print("  %-6s %s" % (k, show(out[k], 12)))
        for B, (s1, s2) in out['side_choice'].items():
            print("  B=%d side1 %s side2 %s" % (B, show(s1, 9), show(s2, 9)))
        print("  prime powers with a class:", out['nHq'])
        if out.get('caps') is not None:
            print("  exclusion L>64: %s  N>64: %s" % (show(out['exL'], 9), show(out['exN'], 9)))
            caps = out['caps']
            print("  allowed pairs (L,|n|): cap r  [cap if decided with lower RHS vs upper mu]")
            for key in sorted(caps):
                print("    %s: %d [%s]" % (key, caps[key], out['caps_robust'][key]))
            print("  max r:", max(caps.values()) if caps else None,
                  " max L:", max(k[0] for k in caps) if caps else None,
                  " max N:", max(k[1] for k in caps) if caps else None,
                  " pairs:", len(caps))
        sys.stdout.flush()


if __name__ == '__main__':
    main()
