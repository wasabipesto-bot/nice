"""Referee B, PR 86: independent recomputation of the first pass (PROOF.md §3) and the
second pass (§4) of `short-direction`, written from the mathematics (not from check.py).

Arithmetic: Python decimal at PREC significant digits.  Every primitive quantity is an
upper bound (coefficients) or lower bound (margins) and is widened by EPS (relative and
absolute) before any comparison; with < 1e9 operations at 40 digits the accumulated
rounding error is < 1e-30, far below EPS = 1e-25.  pi is a 60-digit constant.
Tails of all infinite sums are bounded by explicit integrals (derived in CHECK-B.md).

usage: python3 ledger.py pass1 [M]      first pass, all six g rows
       python3 ledger.py thresh          least M (bisection) for the g = 1 first pass line
       python3 ledger.py pass2 g [Qmax]  second-pass grid for row g
"""
import sys
from decimal import Decimal as Dc, getcontext
from math import gcd
from functools import lru_cache

getcontext().prec = 40
PI = Dc('3.141592653589793238462643383279502884197169399375105820974944')
EPS = Dc('1e-25')
J = 8192
K = 64
ONE = Dc(1)


def up(x):
    return x * (ONE + EPS) + EPS


def lo(x):
    return x * (ONE - EPS) - EPS


def sinpi_abs(t):
    """|sin(pi t)| for Decimal t >= 0 (t exact)."""
    t = t % 2
    if t >= 1:
        t -= 1
    if t > Dc('0.5'):
        t = 1 - t
    x = PI * t
    x2 = x * x
    s = x
    term = x
    n = 1
    while True:
        term = -term * x2 / ((2 * n) * (2 * n + 1))
        s += term
        n += 1
        if abs(term) < Dc('1e-45'):
            break
    return abs(s)


SQ = [Dc(0)] + [Dc(j).sqrt() for j in range(1, J + 1)]


@lru_cache(None)
def coef(a, b):
    """|hat U(j)| for the trapezoid of mean a, smoothing b (strings), j = 0..J (index 0 unused)."""
    A, B = Dc(a), Dc(b)
    den = PI * PI * B
    out = [None]
    for j in range(1, J + 1):
        out.append(up(sinpi_abs(A * j) * sinpi_abs(B * j) / (den * j * j)))
    return out


@lru_cache(None)
def sums(a, b):
    """(total, half-weighted total) over both signs, with tails, as upper bounds."""
    x = coef(a, b)
    B = Dc(b)
    s0 = 2 * sum(x[1:])
    s1 = 2 * sum(SQ[j] * x[j] for j in range(1, J + 1))
    s0 += 2 / (PI * PI * B * J)          # sum_{j>J} 1/(pi^2 b j^2) <= 1/(pi^2 b J), both signs
    s1 += 4 / (PI * PI * B * Dc(J).sqrt())  # sum_{j>J} j^{-3/2} <= 2/sqrt(J)
    return up(s0), up(s1)


@lru_cache(None)
def pdata(p, c):
    """For the forbidden trapezoid: m_j = max_{1<=i<=40} y_i (i^2+j^2)^{1/4} (j<=J), b0, b1, b2."""
    y = coef(p, c)
    C = Dc(c)
    b2 = max(y[1:41])
    mj = [None]
    q4 = {}
    for j in range(1, J + 1):
        best = Dc(0)
        for i in range(1, 41):
            v = y[i] * (Dc(i * i + j * j).sqrt().sqrt())
            if v > best:
                best = v
        mj.append(up(best))
    b0 = Dc(0)
    b1 = Dc(0)
    lo_ = 40
    while lo_ + 80 <= J:
        blk = range(lo_ + 1, lo_ + 81)
        b0 += max(y[l] for l in blk)
        b1 += max(SQ[l] * y[l] for l in blk)
        lo_ += 80
    s = Dc(lo_)
    b0 += (1 / (s * s) + 1 / (80 * s)) / (PI * PI * C)
    b1 += (1 / (s * s.sqrt()) + 2 / (80 * s.sqrt())) / (PI * PI * C)
    return mj, up(b0), up(b1), up(b2)


@lru_cache(None)
def Cval(w, h, p, c):
    x = coef(w, h)
    mj, b0, b1, b2 = pdata(p, c)
    H = Dc(h)
    tot = 2 * sum(x[j] * mj[j] for j in range(1, J + 1))
    tot += b2 * (ONE + Dc(1600) / (J * J)).sqrt().sqrt() * 4 / (PI * PI * H * Dc(J).sqrt())
    return up(tot)


@lru_cache(None)
def Stable(w, h, p, c):
    """Upper bounds S(L,N) for coprime 1<=L,N<=K, sorted decreasing; and the bound for max(L,N)>K."""
    x = coef(w, h)
    y = coef(p, c)
    H, C = Dc(h), Dc(c)
    tailc = 4 / (5 * PI ** 4 * H * C * Dc(K) ** 2 * Dc(K).sqrt())
    vals = []
    for L in range(1, K + 1):
        for N in range(1, K + 1):
            if gcd(L, N) != 1:
                continue
            s = 2 * sum(SQ[k] * x[k * N] * y[k * L] for k in range(1, K + 1))
            s = up(s + tailc / (L * N) ** 2)
            vals.append((s, L, N))
    vals.sort(reverse=True)
    big = up(10 / (3 * PI ** 3 * min(H, C) * (K + 1) ** 2))  # zeta(5/2) < 5/3
    return vals, big


def root(x, k):
    return (x.ln() / k).exp()


def price(g, dplus, B, z, f, M):
    """common term, rank option, slope of the D option (D * slope = D sqrt(a)(Hv+uK))."""
    w, h, p, c = z
    W, Hh, P, Cc = (Dc(s) for s in z)
    a = Dc(dplus * B * B) / M
    u, Hs = sums(w, h)
    v, Ks = sums(p, c)
    sa = a.sqrt()
    common = sa * (Hs * (1 - P) + Ks * W) + (M / max(g, B)).sqrt() * (W + u) * (1 - P + v) / (f * M - 1)
    A1 = root(a, 4)
    V3 = root(a * a * 80 ** 3 / 4, 6)
    V4 = min(V3, root(a ** 3 * Dc(80) ** 6 / 27, 8))
    Cv = Cval(w, h, p, c)
    mj, b0, b1, b2 = pdata(p, c)
    rank = 2 * A1 * (Cv + 2 * (b0 * Hs + b1 * u)) + V4 * u * v + (V3 - V4) * u * (b2 + 2 * b0)
    slope = sa * (Hs * v + u * Ks)
    return up(common), up(rank), up(slope)


def mixed(rank, slope, cap):
    if cap is None:
        return rank
    D2 = max(r * max(L, N) for (L, N), r in cap.items())
    return min(rank, up(slope * Dc(D2).sqrt()))


def elim_ok(cap, g, dplus, B, Q, t, M):
    """Drop directions killed by (6). Returns new dict."""
    out = {}
    for (L, N), r in cap.items():
        A_ = L ** 3 * t * t
        B_ = N ** 3 * g * Q * Q
        if A_ != B_ and dplus * B * B * g * g * r * (A_ + B_) < M:
            continue
        out[L, N] = r
    return out


def force(g, dplus, B, z, f, M, lam, cap, elim=None, iters=12):
    w, h, p, c = z
    base = lo(Dc(w) * (1 - Dc(p)) * lam)
    common, rank, slope = price(g, dplus, B, z, f, M)
    first_mu = None
    for _ in range(iters):
        mu = lo(base - common - mixed(rank, slope, cap))
        if first_mu is None:
            first_mu = mu
        if mu <= 0:
            break
        vals, big = Stable(w, h, p, c)
        if mu <= big:
            break
        new = {}
        for s, L, N in vals:
            r = int((s / mu) ** 2)   # floor; s, mu already widened outward
            if r == 0:
                break
            if cap is not None:
                r = min(r, cap.get((L, N), 0))
            if r:
                new[L, N] = r
        if elim is not None:
            new = elim_ok(new, *elim)
        if new == cap:
            break
        cap = new
        if not cap:
            break
    return cap, first_mu


def lam_of(a0, M, Q1=40, tmax=150):
    e1 = M / (tmax * (M / 20 - 3))
    piu = up(PI)
    return lo(a0 * (1 - piu * piu * e1 * e1 / 6) - (1 + piu * piu * e1 * e1 / 4) / (3 * a0 * Q1 * Q1))


UPD = {1: 1, 3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
FIRST = {1: ('.08499', '.015'), 3: ('.25499', '.045'), 4: ('.33999', '.06'),
         7: ('.55', '.14'), 8: ('.60', '.19'), 9: ('.666', '.23')}


def gs(g, s):
    return str(g * Dc(s))


def pass1(g, M, verbose=True):
    f = Dc(1) / 20 - 2 / M
    assert f * M > 2
    z1 = FIRST[g] + ('.5', '.04')
    W, Hh, P, Cc = (Dc(s) for s in z1)
    a0 = (P - Cc) / g - Dc('1e-6')
    assert W + Hh < g * (Dc('.1') - 5 / M) and 0 < a0 <= Dc('.5') and P - Cc > g * (a0 + 2 / M) and P + Cc < 1 and W + Hh < 1
    lam1 = lam_of(a0, M)
    cap, mu1 = force(g, UPD[g], 1, z1, f, M, lam1, None)
    D2 = None if not cap else max(r * max(L, N) for (L, N), r in cap.items())
    z2 = tuple(gs(g, s) for s in ('.084999', '.015', '.05', '.01'))
    W, Hh, P, Cc = (Dc(s) for s in z2)
    a0 = (P - Cc) / g - Dc('1e-6')
    assert W + Hh < g * (Dc('.1') - 5 / M) and 0 < a0 <= Dc('.5') and P - Cc > g * (a0 + 2 / M) and P + Cc < 1
    lam2 = lam_of(a0, M)
    common, rank, slope = price(g, UPD[g], 1, z2, f, M)
    margin = lo((W - P) * lam2)
    cost = up(common + mixed(rank, slope, cap))
    if verbose:
        print(f"g={g} M={M} lam1={lam1:.9f} first_mu={mu1:.12f} D2={D2} ncap={len(cap) if cap else cap}")
        print(f"   caps={sorted(cap.items()) if cap else cap}")
        print(f"   margin={margin:.15f} cost={cost:.15f} (common={common:.12f} rank={rank:.9f} slope*D={cost-common:.12f}) ok={margin > cost}")
    return margin, cost, D2


KEEP = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8),
        (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
STEPT = {1: 1, 3: 3, 4: 2, 7: 7, 8: 8, 9: 3}
PCS = [('.25', '.12'), ('.5', '.16'), ('.5', '.06'), ('.68', '.10'), ('.8', '.07'), ('.9', '.04'),
       ('.17', '.065'), ('.35', '.16'), ('.5', '.24'), ('.125', '.055')]


def window(g, Q, t, z, M):
    w, h, p, c = (Dc(s) for s in z)
    a0 = (p - c) / g - Dc('1e-6')
    f = min(Dc('.049999') / Q, a0 / t, (a0 - (1 - Dc('.099999') * t) / (2 * Q)) / (2 * t))
    if f * M <= 2:
        return None
    alpha = Dc('.1') - 2 * Q * f - 9 / M
    br = g * (max(Dc(0), 1 - alpha * t) / (2 * Q) + Dc(t) / (2 * M) + t * f)
    if not (alpha > 0 and up(br + 2 * Dc(g) / M) < p - c and p + c < 1 and w + h < g * (Dc('.1') - 5 / M) and w + h < 1):
        return None
    return f


def solve(g, Q, t, M):
    if (g, Q, t) in KEEP:
        return 'class', None
    B = gcd(Q, t)
    dp = UPD[g]
    cap = None
    el = (g, dp, B, Q, t, M)
    for H0 in ('.02', '.03', '.015'):
        for P, C in PCS:
            z = (str(g * (Dc('.099999') - Dc(H0))), str(g * Dc(H0)), P, C)
            f = window(g, Q, t, z, M)
            if f is None:
                continue
            cap, _ = force(g, dp, B, z, f, M, ONE, cap, elim=el)
            if cap is not None and not cap:
                return 'empty', None
    for P0, C0 in (('.04', '.01'), ('.05', '.01'), ('.08', '.005')):
        z = tuple(gs(g, s) for s in ('.084999', '.015', P0, C0))
        f = window(g, Q, t, z, M)
        if f is None:
            continue
        common, rank, slope = price(g, dp, B, z, f, M)
        margin = lo(Dc(z[0]) - Dc(z[2]))
        if margin > up(common + mixed(rank, slope, cap)):
            return 'projection', None
    if g == 1 and Q == t and cap is not None and set(cap) == {(1, 1)}:
        R0 = cap[1, 1]
        if 2 * R0 * Q ** 4 < M:
            return 'diagonal', R0
    return 'kept', cap


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'pass1':
        M = Dc(sys.argv[2]) if len(sys.argv) > 2 else Dc(40_000_000_000)
        for g in (1, 3, 4, 7, 8, 9):
            pass1(g, M)
            sys.stdout.flush()
    elif cmd == 'thresh':
        g = int(sys.argv[2]) if len(sys.argv) > 2 else 1
        loM, hiM = Dc(10 ** 9), Dc(4 * 10 ** 10)
        for _ in range(22):
            mid = ((loM * hiM).sqrt()).to_integral_value()
            mg, co, D2 = pass1(g, mid, verbose=False)
            print(f"M={mid} margin-cost={mg-co:.3e} D2={D2}", flush=True)
            if mg > co:
                hiM = mid
            else:
                loM = mid
        print("least M found (pass) <=", hiM, "fails at", loM)
    elif cmd == 'pass2':
        g = int(sys.argv[2])
        Qmax = int(sys.argv[3]) if len(sys.argv) > 3 else 40
        M = Dc(40_000_000_000)
        from collections import Counter
        cnt = Counter()
        for Q in range(1, Qmax + 1):
            for t in range(STEPT[g], 151, STEPT[g]):
                res, info = solve(g, Q, t, M)
                cnt[res] += 1
                if res in ('kept', 'diagonal', 'class'):
                    print(g, Q, t, res, info if res != 'kept' else sorted(info.items()) if info else info, flush=True)
        print('g', g, dict(cnt), flush=True)
