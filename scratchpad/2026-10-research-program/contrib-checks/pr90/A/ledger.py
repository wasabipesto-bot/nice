"""Referee A, PR 90: own recomputation of the finite ledger of spaced-lifts/PROOF.md §§2-6.

Written from the text of PROOF.md (formulas (2)-(13)); every bound is directed (lower bounds for main terms and
margins, upper bounds for costs), exact rationals, with the tails stated in the text re-derived in CHECK-A.md.
Usage: python3 ledger.py [M]   (M = assumed lower bound on m, default 10^9)
"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt
from arith import (up, dn, cdiv, PI_HI, PI_LO, sqrt_hi, sqrt_lo, root_hi, trap, sums, SC, SQ_HI, NMAX)

UP = {3: 3, 4: 8, 7: 7, 8: 8, 9: 27}          # d_+ (Lemma G)
STEP = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}         # divisor of t (Lemma G)
BOX = {3: (16, 80), 4: (16, 80), 7: (30, 100), 8: (30, 100), 9: (30, 100)}
KEEP = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8),
        (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
PPM = 10 ** 6


def ppm(x):
    return float(x) * 1e6


class Ctx:
    def __init__(self, M):
        self.M = M
        self.T0 = Fr(M, 20) - 3
        self.a = Fr(1, 2) - Fr(1, M)
        self.Y0 = 2 * self.a / 3
        self.Y = up(1 / (2 * PI_LO ** 2 * self.a ** 2))
        self.v = 1 - self.Y0
        # K = sum_{i != 0} sqrt|i| Y_i <= 2Y (sum_{i<=64} i^{-3/2} + 2/sqrt 64)
        s = sum(Fr(SC, i * SQ_LO_i(i)) for i in range(1, 65))
        self.K = up(2 * self.Y * (s + Fr(2, 8)))


def SQ_LO_i(i):
    return isqrt(i * SC * SC)          # floor(sqrt(i) * SC)


def Xf(X, j):
    return Fr(X[j], SC)


# ---------------------------------------------------------------- §2

def rank_transposed(C, g, w, h, B):
    """(5) with the coordinates exchanged: ranks in the address index j, blocks of B in j; cells y_i <= Y/i^2."""
    d = UP[g]
    M = C.M
    X = trap(w, h)
    u, H = sums(w, h)
    k = B // 2
    tt = k + ((NMAX - k) // B) * B
    b0 = sum(max(X[s + 1:s + B + 1]) for s in range(k, tt, B))
    b1 = sum(max(X[j] * SQ_HI[j] for j in range(s + 1, s + B + 1)) for s in range(k, tt, B))
    b0 = up(Fr(b0, SC) + (1 + Fr(tt, B)) / (PI_LO ** 2 * h * tt * tt))
    b1 = up(Fr(b1, SC * SC) + (1 + Fr(2 * tt, B)) / (PI_LO ** 2 * h * tt * sqrt_lo(tt)))
    peak = Fr(max(X[1:k + 1]), SC)
    E = 1024
    tot = Fr(0)
    for i in range(1, E + 1):
        mx = max(Fr(X[j], SC) * root_hi(i * i + j * j, 4) for j in range(1, k + 1))
        tot += mx / (i * i)
    cen = 2 * C.Y * tot + 2 * C.Y * peak * root_hi(1 + Fr(k * k, E * E), 4) * 2 / sqrt_lo(E)
    a1 = Fr(d, M)
    V3 = root_hi(a1 ** 2 * B ** 3 / 4, 6)
    V4 = min(V3, root_hi(a1 ** 3 * B ** 6 / 27, 8))
    return up(2 * root_hi(a1, 4) * (cen + 2 * (b0 * C.K + b1 * C.v)) + V4 * u * C.v + (V3 - V4) * C.v * (peak + 2 * b0))


def directions(C, g, out):
    M = C.M
    q0, t0 = BOX[g]
    w, h = g * Fr(8, 100), g * Fr(19999, 10 ** 6)
    assert w + h < g * (Fr(1, 10) - Fr(5, M))
    X = trap(w, h)
    u, H = sums(w, h)
    a = C.a
    main = w * a * a / g
    loss = up(w * ((C.Y0 - a * a / g) * (Fr(M) / (2 * C.T0 * t0)) ** 2 + 2 * Fr(g) ** 3 / (3 * PI_LO ** 4 * a * a * q0 ** 3)))
    sa = sqrt_hi(Fr(UP[g], M))
    common = up(sa * (C.K * w + C.Y0 * H) + sqrt_hi(Fr(M, g)) * (w + u) / C.T0)
    slope = up(sa * (C.K * u + H * C.v))
    Bv = {3: 22, 4: 16, 7: 12, 8: 10, 9: 10}[g]
    err0 = rank_transposed(C, g, w, h, Bv)
    err = err0
    out.append(f"§2 g={g}: origin {ppm(main):.3f} loss {ppm(loss):.3f} common {ppm(common):.3f} initial(5) {ppm(err0):.3f}")
    J, KB = 32, 128
    tail = up(4 * C.Y / (3 * PI_LO * KB * sqrt_lo(KB)))
    cap = None
    for it in range(20):
        mu = main - loss - common - err
        if cap is None:
            b1 = 2 * w * C.Y * 3 / Fr(J + 1) ** 2
            b2 = 2 * C.Y * Fr(7, 5) / (PI_LO ** 2 * h * (J + 1) ** 2)
            assert mu > max(b1, b2), (g, mu, b1, b2)
            pairs = [(L, N) for L in range(1, J + 1) for N in range(1, J + 1) if gcd(L, N) == 1]
        else:
            pairs = list(cap)
        nxt = {}
        for (L, N) in pairs:
            f = [Fr(0)] + [2 * C.Y * Fr(X[kk * N], SC) / (kk * L) ** 2 for kk in range(1, KB + 1)]
            tl = tail / (L * L * N)

            def mass(r):
                return sum(f[kk] * sqrt_hi(gcd(kk, r)) for kk in range(1, KB + 1)) + tl
            r = int((mass(0) / mu) ** 2)
            if cap is not None:
                r = min(r, cap[(L, N)])
            while r and mass(r) ** 2 < r * mu * mu:
                r -= 1
            if r:
                nxt[(L, N)] = r
        D2 = max(r * max(L, N) for (L, N), r in nxt.items())
        err = min(err, up(slope * sqrt_hi(D2)))
        if nxt == cap:
            break
        cap = nxt
    mu = main - loss - common - err
    out.append(f"§2 g={g}: rounds {it + 1} final mu {ppm(mu):.3f} D2 {D2} caps {sorted(cap.items())}")
    return cap, mu


# ---------------------------------------------------------------- §3

def diagonal(C, g, w, h, p, c, rcap):
    """W for L=N=1 via translates (10): max over r <= rcap."""
    R = 64
    x, y = trap(w, h), trap(p, c)
    rows = []
    for t in range(1, 2 * R + 1):
        row = [(i, y[abs(i)] * x[abs(i + t)]) for i in range(-R, R + 1) if i != 0 and i + t != 0 and abs(i + t) <= R]
        rows.append((t, row))
    U_, H_ = sums(w, h)
    V_, G_ = sums(p, c)
    ut, Ht = sums(w, h, R)
    vt, Kt = sums(p, c, R)
    tailv = ut * G_ + Ht * V_ + vt * H_ + Kt * U_
    best = None
    sqg = {}
    for r in range(1, rcap + 1):
        wts = [[SQ_HI[gcd(r, i - b)] if gcd(r, i - b) > 0 else 0 for i in range(r)] for b in range(r)]
        val = 0
        for t, row in rows:
            acc = [0] * r
            for i, bb in row:
                acc[i % r] += bb
            m = max(sum(acc[i] * wb[i] for i in range(r)) for wb in wts)
            val += 2 * SQ_HI[t] * m
        tot = Fr(val, SC ** 4) + tailv * sqrt_hi(r)
        if best is None or tot > best[0]:
            best = (tot, r)
    return best


def project(C, g, cap, out):
    M = C.M
    w, h, p, c = (g * Fr(s) for s in ('.084999', '.015', '.052', '.012'))
    A1 = Fr('.039999')
    assert w + h < g * (Fr(1, 10) - Fr(5, M)) and p - c > g * (A1 + Fr(2, M)) and p + c < 1
    q1, t1 = (40, 150) if g in (3, 4) else BOX[g]
    e1 = Fr(M) / (t1 * C.T0)
    lam = A1 * (1 - PI_HI ** 2 * e1 ** 2 / 6) - (1 + PI_HI ** 2 * e1 ** 2 / 4) / (3 * A1 * q1 * q1)
    U_, H_ = sums(w, h)
    V_, G_ = sums(p, c)
    sa = sqrt_hi(Fr(UP[g], M))
    common = sa * (H_ * (1 - p) + G_ * w) + sqrt_hi(Fr(M, g)) * (w + U_) * (1 - p + V_) / C.T0
    res = []
    for (L, N), r in sorted(cap.items()):
        mult = Fr(1) if L != 1 else Fr(cdiv((N * (w + h)).numerator, (N * (w + h)).denominator), N)
        if g in (3, 4) and L == N == 1:
            dv, rw = diagonal(C, g, w, h, p, c, r)
            mixed = dv
            note = f"diag worst r={rw}"
        else:
            mixed = sqrt_hi(r * max(L, N)) * (H_ * V_ + G_ * U_)
            note = ""
        margin = lam * (w - p * mult)
        cost = common + sa * mixed
        res.append((cost / margin, L, N, margin, cost, note))
        out.append(f"§3 g={g} (L,N)=({L},{N}) r<={r}: margin {ppm(margin):.3f} cost {ppm(cost):.3f} ratio {float(cost / margin):.6f} {note}")
    worst = max(res, key=lambda z: z[0])
    out.append(f"§3 g={g} WORST (L,N)=({worst[1]},{worst[2]}) margin {ppm(worst[3]):.3f} cost {ppm(worst[4]):.3f} ratio {float(worst[0]):.6f}  [{float(dn(worst[3] - worst[4]))*1e6:.3f} ppm slack]")
    return A1, lam, worst


# ---------------------------------------------------------------- §4

def bridge(C, g, cap, A1, lam, out):
    M = C.M
    q0, t0 = BOX[g]
    count = 0
    fails = 0
    eq = []
    maxlhs = 0
    for q in range(1, 41):
        for t in range(STEP[g], 151, STEP[g]):
            if q <= q0 and t <= t0:
                continue
            for (L, N), r in cap.items():
                count += 1
                lhs = UP[g] * g * g * r * (L ** 3 * t * t + N ** 3 * g * q * q)
                maxlhs = max(maxlhs, lhs)
                if lhs >= M:
                    fails += 1
                if L ** 3 * t * t == N ** 3 * g * q * q:
                    mu = A1 - min(Fr(1), (Fr(M) / (2 * C.T0 * t)) ** 2) / (3 * A1 * q * q) - Fr(1, 10 ** 5)
                    eq.append((mu, q, t, L, N))
    s = f"§4 g={g}: tested {count}, (11)-bound failures {fails}, largest d+ g^2 r (L^3t^2+N^3gQ^2) = {maxlhs}, equalities {len(eq)}"
    if eq:
        mu, q, t, L, N = min(eq)
        s += f"; min lambda' {ppm(mu):.3f} at (Q,t)=({q},{t}) dir ({L},{N}) vs lambda {ppm(lam):.3f}: {'OK' if mu >= lam else 'FAIL'}"
        # Check the remainder bound used in lambda'
        rem = Fr(40 * 40) / C.T0 ** 2 + 2 / (PI_LO ** 2 * A1 * 10 ** 6)
        s += f"; remainder {float(rem):.3e} < 1e-5: {rem < Fr(1, 10 ** 5)}"
        okeq = all(e[0] >= lam for e in eq)
    else:
        okeq = True
    out.append(s)
    return count, fails == 0 and okeq


# ---------------------------------------------------------------- §5

def rank_plain(C, e_plus, w, h, p, c, B=80):
    """(5): ranks in the cell index i, blocks of B; a1 = e_plus/M. Returns (axes, mass, rank, slope)."""
    M = C.M
    x, y = trap(w, h), trap(p, c)
    u, H = sums(w, h)
    v, K = sums(p, c)
    a1 = Fr(e_plus, M)
    A4 = root_hi(a1, 4)
    A2 = sqrt_hi(a1)
    axes = A2 * (H * (1 - p) + K * w)
    mass = (w + u) * (1 - p + v)
    k = B // 2
    # central: sum over |j| <= 4096 of x_j * max_{1<=|i|<=k} y_i (i^2+j^2)^{1/4}; i>=25 bounded via (25^2+j^2)^{1/4}/(25 pi)
    cen = _central(w, h, p, c, k)
    cen += up(4 / (PI_LO ** 2 * h * 64) * min(p, 1 - p) * root_hi(1 + Fr(k * k, NMAX * NMAX), 4))
    tt = k + ((NMAX - k) // B) * B
    b0 = sum(max(y[s + 1:s + B + 1]) for s in range(k, tt, B))
    b1 = sum(max(y[i] * SQ_HI[i] for i in range(s + 1, s + B + 1)) for s in range(k, tt, B))
    b0 = up(Fr(b0, SC) + (1 + Fr(tt, B)) / (PI_LO ** 2 * c * tt * tt))
    b1 = up(Fr(b1, SC * SC) + (1 + Fr(2 * tt, B)) / (PI_LO ** 2 * c * tt * sqrt_lo(tt)))
    b2 = Fr(max(y[1:k + 1]), SC)
    V3 = root_hi(a1 ** 2 * B ** 3 / 4, 6)
    V4 = min(V3, root_hi(a1 ** 3 * B ** 6 / 27, 8))
    rank = up(2 * A4 * (cen + 2 * (b0 * H + b1 * u)) + V4 * u * v + (V3 - V4) * u * (b2 + 2 * b0))
    slope = up(A2 * (H * v + K * u))
    return up(axes), up(mass), rank, slope


_cen_cache = {}
_R4 = {}


def r4(i, j):
    key = (i, j)
    if key not in _R4:
        _R4[key] = root_hi(i * i + j * j, 4)
    return _R4[key]


def _central(w, h, p, c, k):
    key = (w, h, p, c, k)
    if key in _cen_cache:
        return _cen_cache[key]
    x, y = trap(w, h), trap(p, c)
    # y_i <= |sin(pi p i)|/(pi i) <= min(p,1-p)... use the stronger: for i>=25 y_i <= 1/(pi i) (inverse linear)
    # (i^2+j^2)^{1/4}/(pi i) decreasing in i, so for i >= 25 the product is <= (25^2+j^2)^{1/4}/(25 pi)
    tot = 0
    yl = [Fr(y[i], SC) for i in range(0, min(k, 24) + 1)]
    for j in range(1, NMAX + 1):
        best = max(yl[i] * r4(i, j) for i in range(1, min(k, 24) + 1))
        if k >= 25:
            best = max(best, r4(25, j) / (25 * PI_LO))
        tot += Fr(x[j], SC) * best
    res = up(2 * tot)
    _cen_cache[key] = res
    return res


def line_vals(w, h, p, c):
    """upper bounds of 2 sum_k sqrt(k) x_{kN} y_{kL} for coprime 1<=L,N<=64 (with tails), and the bound beyond 64."""
    x, y = trap(w, h), trap(p, c)
    Kk = 64
    tl = 4 / (5 * PI_LO ** 4 * h * c * Kk ** 2 * 8)    # 64^{5/2} = 64^2 * 8
    vals = []
    for L in range(1, Kk + 1):
        for N in range(1, Kk + 1):
            if gcd(L, N) != 1:
                continue
            s = sum(SQ_HI[j] * x[j * N] * y[j * L] for j in range(1, Kk + 1))
            vals.append((up(Fr(2 * s, SC ** 3) + tl / (L * N) ** 2), L, N))
    vals.sort(reverse=True)
    beyond = up(10 / (3 * PI_LO ** 3 * min(h, c) * 65 ** 2))
    return beyond, vals


_line_cache = {}


def line(z):
    if z not in _line_cache:
        _line_cache[z] = line_vals(*z)
    return _line_cache[z]


def window(C, g, q, t, z):
    M = C.M
    w, h, p, c = z
    a2 = (p - c) / g - Fr(1, PPM)
    f = min(Fr('.049999') / q, a2 / t, (a2 - (1 - Fr('.099999') * t) / (2 * q)) / (2 * t))
    if f * M <= 2:
        return None
    alpha = Fr(1, 10) - 2 * q * f - Fr(9, M)
    Dv = g * (max(Fr(0), 1 - alpha * t) / (2 * q) + Fr(t, 2 * M) + t * f)
    ok = alpha > 0 and Dv + Fr(2 * g, M) < p - c and p + c < 1 and w + h < 1 and w + h < g * (Fr(1, 10) - Fr(5, M))
    assert ok, (g, q, t, z)
    return f


def price(C, g, B1, z, f):
    w, h, p, c = z
    axes, mass, rank, slope = _parts(C, UP[g] * B1 * B1, z)
    common = axes + sqrt_hi(Fr(C.M, max(g, B1))) * mass / (C.M * f - 1)
    return common, rank, slope


_parts_cache = {}


def _parts(C, e_plus, z):
    key = (e_plus, z)
    if key not in _parts_cache:
        _parts_cache[key] = rank_plain(C, e_plus, *z)
    return _parts_cache[key]


def mixed(rank, slope, cap):
    if cap is None:
        return rank
    return min(rank, up(slope * sqrt_hi(max(r * max(L, N) for (L, N), r in cap.items()))))


TIGHT = []
CUR = [None]
LINEQ = []
ELIM = []


def force(C, g, B1, z, f, cap):
    w, h, p, c = z
    common, rank, slope = price(C, g, B1, z, f)
    for _ in range(6):
        mu = w * (1 - p) - common - mixed(rank, slope, cap)
        if mu <= 0:
            break
        beyond, vals = line(z)
        if mu <= beyond:
            break
        new = {}
        allowed = [(val, L, N) for val, L, N in vals if cap is None or (L, N) in cap]
        if allowed:
            LINEQ.append((float((allowed[0][0] / mu) ** 2), g, B1, z, CUR[0], allowed[0][1], allowed[0][2], float(mu)))
        for val, L, N in vals:
            r = int((val / mu) ** 2)
            if not r:
                break
            if cap is not None:
                r = min(r, cap.get((L, N), 0))
            if r:
                new[(L, N)] = r
        if not new or new == cap:
            return new
        cap = new
    return cap


def tests(g):
    for h in (Fr('.02'), Fr('.03'), Fr('.015')):
        for P_, C_ in (('.25', '.12'), ('.5', '.16'), ('.5', '.06'), ('.68', '.10'), ('.80', '.07'), ('.90', '.04'),
                       ('.17', '.065'), ('.35', '.16'), ('.5', '.24'), ('.125', '.055')):
            yield (g * (Fr('.099999') - h), g * h, Fr(P_), Fr(C_))


def solve(C, g, q, t):
    CUR[0] = (g, q, t)
    if (g, q, t) in KEEP:
        return 'class', None
    B1 = gcd(q, t)
    cap = None
    for z in tests(g):
        f = window(C, g, q, t, z)
        if f is None:
            continue
        cap = force(C, g, B1, z, f, cap)
        if cap is None:
            continue
        if not cap:
            return 'line', None
        for (L, N), r in cap.items():
            lhs = UP[g] * B1 ** 2 * g * g * r * (L ** 3 * t * t + N ** 3 * g * q * q)
            if L ** 3 * t * t != N ** 3 * g * q * q and lhs < C.M:
                ELIM.append((lhs, g, q, t, L, N, r))
        cap = {(L, N): r for (L, N), r in cap.items()
               if L ** 3 * t * t == N ** 3 * g * q * q or UP[g] * B1 ** 2 * g * g * r * (L ** 3 * t * t + N ** 3 * g * q * q) >= C.M}
        if not cap:
            return 'eliminate', None
    for p0, c0 in (('.04', '.01'), ('.05', '.01'), ('.08', '.005')):
        z = tuple(g * Fr(s) for s in ('.084999', '.015', p0, c0))
        f = window(C, g, q, t, z)
        if f is not None:
            common, rank, slope = price(C, g, B1, z, f)
            margin = z[0] - z[2]
            cost = common + mixed(rank, slope, cap)
            if margin > cost:
                TIGHT.append((float(cost / margin), g, q, t, 'projection'))
                return 'project', None
    return 'open', cap


# ---------------------------------------------------------------- §6

def sharpened(C, q, d, out):
    M = C.M
    g = 4
    if q == 1:
        w, h, p, c = map(Fr, ('.25', '.149999', '.915', '.035'))
    else:
        w, h, p, c = map(Fr, ('.39', '.009999', '.335', '.01'))
    z = (w, h, p, c)
    assert w + h < 4 * (Fr(1, 10) - Fr(5, M))
    f = window(C, 4, q, 6, z)
    T = f * M - 1
    S = sqrt_hi(Fr(M, q * d)) / T            # e_- = Q d
    b = sqrt_hi(1 / T) / 4                   # 1/(4 sqrt T) >= s^{3/2}/(4T^2) for s < T
    a1 = Fr(d * q * q, M)                    # e_+ = Q^2 d
    A = root_hi(a1, 4)
    A2 = sqrt_hi(a1)
    if A * A > A2:
        A2 = A * A
    u, H = sums(w, h)
    v, K = sums(p, c)
    base = S * ((w + u) * (1 - p + v) - w * (1 - p))
    if q == 3:
        J = 64
        assert b + 2 * 8 * A2 <= S, "b + 2 A^2 sqrt 64 <= S"
        _, Ht = sums(w, h, J)
        _, Kt = sums(p, c, J)
        cost = base + A2 * (Ht * (1 - p + v) + Kt * (w + u))
        margin = w - p
        out.append(f"§6 Q=3 d={d}: margin {ppm(margin):.3f} cost {ppm(cost):.3f} ratio {float(cost / margin):.6f}")
        return cost < margin, float(cost / margin)
    # Q = 1
    L = 18
    k = L // 2
    V = root_hi(Fr(d * d * L ** 3, 4 * M * M), 6)
    S1 = max(S, V + b)
    assert b + 64 * A2 <= S, "b + 64 A^2 <= S"
    cost = base + (S1 - S) * u * v
    _, Ht = sums(w, h, NMAX)
    _, Kt = sums(p, c, NMAX)
    cost += A2 * (Ht * (1 - p) + Kt * w)
    x, y = trap(w, h), trap(p, c)
    J = 256
    I = k + L * 16
    tot = Fr(0)
    yv = [Fr(y[i], SC) for i in range(I + 1)]
    for n in range(1, J + 1):
        vals = [yv[i] * max(Fr(0), A * r4(n, i) + b - S1) for i in range(1, I + 1)]
        blk = max(vals[:k]) + 2 * sum(max(vals[s:s + L]) for s in range(k, I, L))
        tot += 4 * Fr(x[n], SC) * blk
    cost += tot
    zb0 = (1 + Fr(I, L)) / (PI_LO ** 2 * c * I * I)
    zb1 = (1 + Fr(2 * I, L)) / (PI_LO ** 2 * c * I * sqrt_lo(I))
    cost += 4 * A * (H * zb0 + u * zb1)

    def maxima(vs):
        return max(vs[:k]) + 2 * sum(max(vs[s:s + L]) for s in range(k, I, L))
    s0 = maxima(yv[1:I + 1])
    s1 = maxima([yv[i] * Fr(SQ_HI[i], SC) for i in range(1, I + 1)])
    ux, hx = sums(w, h, J)
    cost += 2 * A * (s0 * hx + s1 * ux)
    margin = w * (1 - p)
    mu = margin - cost
    res = f"§6 Q=1 d={d}: margin {ppm(margin):.3f} cost {ppm(cost):.3f} ratio {float(cost / margin):.6f}"
    ok = mu > 0
    if mu > 0:
        beyond, vals = line(z)
        assert mu > beyond
        worst = 0
        for val, Ll, Nn in vals:
            r = int((val / mu) ** 2)
            if not r:
                break
            if 36 * Ll ** 3 == 4 * Nn ** 3:
                ok = False
            worst = max(worst, d * 16 * r * (36 * Ll ** 3 + 4 * Nn ** 3))
        res += f"; largest d*16*r*(36L^3+4N^3) = {worst} < M: {worst < M}"
        ok = ok and worst < M
    out.append(res)
    return ok, float(cost / margin)


def main():
    M = int(sys.argv[1]) if len(sys.argv) > 1 else 10 ** 9
    only = sys.argv[2] if len(sys.argv) > 2 else 'all'
    C = Ctx(M)
    out = [f"M = {M}"]
    allok = True
    from collections import Counter
    if only in ('all', 'front'):
        tot_bridge = 0
        for g in (3, 4, 7, 8, 9):
            cap, mu = directions(C, g, out)
            A1, lam, worst = project(C, g, cap, out)
            allok &= worst[0] < 1
            if g in (3, 4):
                n, ok = bridge(C, g, cap, A1, lam, out)
                tot_bridge += n
                allok &= ok
            print('\n'.join(out), flush=True)
            out.clear()
        print(f"bridge combinations: {tot_bridge}", flush=True)
    if only in ('all', 'grid'):
        total = 0
        for g in (3, 4, 7, 8, 9):
            cnt = Counter()
            q0, t0 = BOX[g]
            for q in range(1, q0 + 1):
                for t in range(STEP[g], t0 + 1, STEP[g]):
                    total += 1
                    if (g, q, t) == (4, 2, 2):
                        # parity: x even, 4 | m: 2x^3 - 4mA = 16(..) cannot be +-8; check residues mod 16
                        assert all((2 * xx ** 3 - s * 8) % 16 for xx in range(0, 16, 2) for s in (1, -1))
                        cnt['parity'] += 1
                        continue
                    res, cap = solve(C, g, q, t)
                    if res == 'open':
                        out.append(f"open: g={g} Q={q} t={t} cap={cap}")
                        if g == 4 and t == 6 and q in (1, 3):
                            oks = [sharpened(C, q, d, out) for d in (4, 8)]
                            res = 'sharp' if all(o for o, _ in oks) else 'FAIL'
                        else:
                            res = 'FAIL'
                    cnt[res] += 1
                    if res == 'FAIL':
                        allok = False
            out.append(f"grid g={g}: {sum(cnt.values())} {dict(cnt)}")
            print('\n'.join(out), flush=True)
            out.clear()
        print(f"grid triples: {total}")
        if TIGHT:
            TIGHT.sort(reverse=True)
            print("tightest projection decisions:", TIGHT[:5])
    print("ALL OK" if allok else "SOMETHING FAILED", flush=True)


if __name__ == '__main__':
    main()
