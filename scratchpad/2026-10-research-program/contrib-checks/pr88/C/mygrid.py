"""Referee C (pr88): spaced-lifts §5, the grid of 2,826 triples (g, Q, t) in the smaller boxes,
re-done from the text: (12) with caps, the elimination (11), projection; then the §6 rows are
reported as 'open' here (they are closed by spaced.py's §6 lines) and (4,2,2) by parity.
Own code. Costs are upper bounds, margins lower bounds; integer sums at scale 10^30 rounded up.
"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt
from decimal import Decimal as D
from collections import Counter
from iv import *

M = 10 ** 9
SC = 10 ** 30
UPd = {3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
STEP = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}
BOX = {3: (16, 80), 4: (16, 80), 7: (30, 100), 8: (30, 100), 9: (30, 100)}
KEEP = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8),
        (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
PIL = Fr(PI_LO)


def Fu(x):  # Decimal upper -> Fraction
    return Fr(x)


# r4[j][i] >= (i^2+j^2)^(1/4) * 10^20, i <= 40, j <= 4096 ; sq[k] >= sqrt(k) 10^15
def r4(i, j):
    s = isqrt((i * i + j * j) * 10 ** 40) + 1
    return isqrt(s * 10 ** 20) + 1


SQ = [0] + [isqrt(k * 10 ** 30) + 1 for k in range(1, 4097)]   # sqrt(k) * 10^15, up
R4 = [None] + [[0] + [r4(i, j) for i in range(1, 41)] for j in range(1, 4097)]

_tz = {}


def trap(w, h):
    """integer upper coefficients (scale SC), and Fraction uppers of u (sum), H (sqrt-sum), plus tails beyond 64/4096"""
    key = (w, h)
    if key in _tz:
        return _tz[key]
    x = [0] + [int(UP.multiply(trap_coef(w, h, n)[1], SC)) + 1 for n in range(1, 4097)]
    tu = Fr(2) / (PIL ** 2 * h * 4096)
    th = Fr(4) / (PIL ** 2 * h * 64)
    u = Fr(2 * sum(x[1:]), SC) + tu
    H = Fr(2 * sum(x[j] * SQ[j] for j in range(1, 4097)), SC * 10 ** 15) + th
    _tz[key] = (x, u, H)
    return _tz[key]


def zdata(w, h, p, c, B=80):
    x, u, H = trap(w, h)
    y, v, Kc = trap(p, c)
    k = B // 2
    # central block over i (cell), both signs of j: C5 = sum_j x_j max_{|i|<=40} y_i (i^2+j^2)^(1/4)
    tot = 0
    for j in range(1, 4097):
        mx = max(y[i] * R4[j][i] for i in range(1, k + 1))
        tot += x[j] * mx
    C5 = Fr(2 * tot, SC * SC * 10 ** 20)
    # |j| > 4096: max_i y_i (i^2+j^2)^(1/4) <= min(p,1-p) sqrt j (1 + 40^2/4096^2); H tail beyond 4096
    Htail = Fr(4) / (PIL ** 2 * h * 64)
    C5 += Htail * min(p, 1 - p) * (1 + Fr(40 * 40, 4096 * 4096))
    # outer positive blocks of y: [41..120], ...
    b0 = b1 = Fr(0)
    i = k
    while i + B <= 4096:
        b0 += Fr(max(y[l] for l in range(i + 1, i + B + 1)), SC)
        b1 += Fr(max(y[l] * SQ[l] for l in range(i + 1, i + B + 1)), SC * 10 ** 15)
        i += B
    t = i
    b0 += (1 + Fr(t, B)) / (PIL ** 2 * c * t * t)
    b1 += (1 + Fr(2 * t, B)) / (PIL ** 2 * c * t * Fr(isqrt(t)))
    b2 = Fr(max(y[1:k + 1]), SC)
    # line values for L, N <= 64 (sqrt k, 64 terms, tail), sorted
    tl = Fr(4) / (5 * PIL ** 4 * h * c * 32768)
    vals = []
    for L in range(1, 65):
        for N in range(1, 65):
            if gcd(L, N) != 1:
                continue
            s = sum(SQ[kk] * x[kk * N] * y[kk * L] for kk in range(1, 65))
            vals.append((2 * (Fr(s, SC * SC * 10 ** 15) + tl / (L * N) ** 2), L, N))
    vals.sort(reverse=True)
    big = Fr(10) / (3 * PIL ** 3 * min(h, c) * 65 * 65)
    return dict(u=u, H=H, v=v, K=Kc, C5=C5, b0=b0, b1=b1, b2=b2, vals=vals, big=big, w=w, p=p)


_zd = {}


def Z(w, h, p, c):
    key = (w, h, p, c)
    if key not in _zd:
        _zd[key] = zdata(w, h, p, c)
    return _zd[key]


def rt_hi(x, k):
    return Fr(root_hi(fr_hi(x), k))


def price(g, B1, zd, f, B=80):
    a1 = Fr(UPd[g] * B1 * B1, M)
    A = rt_hi(a1, 4)
    A2 = Fr(sqrt_hi(fr_hi(a1)))
    w, p = zd['w'], zd['p']
    u, H, v, K = zd['u'], zd['H'], zd['v'], zd['K']
    axes = A2 * (H * (1 - p) + K * w)
    e_lo = max(g, B1)
    S = Fr(sqrt_hi(fr_hi(Fr(M, e_lo)))) / (f * M - 1)
    common = axes + S * (w + u) * (1 - p + v)
    V3 = rt_hi(a1 * a1 * B ** 3 / 4, 6)
    V4 = min(V3, rt_hi(a1 ** 3 * B ** 6 / 27, 8))
    rank = 2 * A * (zd['C5'] + 2 * (zd['b0'] * H + zd['b1'] * u)) + V4 * u * v + (V3 - V4) * u * (zd['b2'] + 2 * zd['b0'])
    slope = A2 * (H * v + K * u)
    return common, rank, slope


def mixed(rank, slope, cap):
    if cap is None:
        return rank
    d2 = max(r * max(L, N) for (L, N), r in cap.items())
    return min(rank, slope * Fr(sqrt_hi(D(d2))))


def window(g, q, t, w, h, p, c):
    a2 = (p - c) / g - Fr(1, 10 ** 6)
    f = min(Fr("0.049999") / q, a2 / t, (a2 - (1 - Fr("0.099999") * t) / (2 * q)) / (2 * t))
    if f * M <= 2:
        return None
    alpha = Fr(1, 10) - 2 * q * f - Fr(9, M)
    Dd = g * (max(Fr(0), 1 - alpha * t) / (2 * q) + Fr(t, 2 * M) + t * f)
    assert alpha > 0 and Dd + Fr(2 * g, M) < p - c and p + c < 1 and w + h < g * (Fr(1, 10) - Fr(5, M))
    return f


def force(g, B1, zd, f, cap):
    w, p = zd['w'], zd['p']
    base = w * (1 - p)
    common, rank, slope = price(g, B1, zd, f)
    for _ in range(6):
        mu = base - common - mixed(rank, slope, cap)
        if mu <= 0 or mu <= zd['big']:
            break
        new = {}
        for val, L, N in zd['vals']:
            r = int((val / mu) ** 2)
            if r == 0:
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
    for h0 in (Fr("0.02"), Fr("0.03"), Fr("0.015")):
        for P, C in (("0.25", "0.12"), ("0.5", "0.16"), ("0.5", "0.06"), ("0.68", "0.10"), ("0.80", "0.07"),
                     ("0.90", "0.04"), ("0.17", "0.065"), ("0.35", "0.16"), ("0.5", "0.24"), ("0.125", "0.055")):
            yield g * (Fr("0.099999") - h0), g * h0, Fr(P), Fr(C)


def solve(g, q, t):
    B1 = gcd(q, t)
    cap = None
    for z in tests(g):
        f = window(g, q, t, *z)
        if f is None:
            continue
        cap = force(g, B1, Z(*z), f, cap)
        if cap is None:
            continue
        if not cap:
            return 'line', None
        cap = {(L, N): r for (L, N), r in cap.items()
               if L ** 3 * t * t == N ** 3 * g * q * q or UPd[g] * B1 * B1 * g * g * r * (L ** 3 * t * t + N ** 3 * g * q * q) >= M}
        if not cap:
            return 'eliminate', None
    for P, C in (("0.04", "0.01"), ("0.05", "0.01"), ("0.08", "0.005")):
        z = tuple(g * Fr(s) for s in ("0.084999", "0.015", P, C))
        f = window(g, q, t, *z)
        if f is not None:
            zd = Z(*z)
            common, rank, slope = price(g, B1, zd, f)
            if z[0] - z[2] > common + mixed(rank, slope, cap):
                return 'project', None
    return 'open', cap


if __name__ == "__main__":
    gs = [int(s) for s in sys.argv[1:]] or [3, 4, 7, 8, 9]
    for g in gs:
        cnt = Counter()
        opens = []
        q0, t0 = BOX[g]
        for q in range(1, q0 + 1):
            for t in range(STEP[g], t0 + 1, STEP[g]):
                if (g, q, t) in KEEP:
                    cnt['class'] += 1
                    continue
                if (g, q, t) == (4, 2, 2):
                    assert all((q * xx ** 3 - s * g * t) % 16 for xx in range(0, 16, 2) for s in (1, -1))
                    cnt['parity'] += 1
                    continue
                res, cap = solve(g, q, t)
                cnt[res] += 1
                if res == 'open':
                    opens.append((q, t, cap))
        print("g=%d triples %d %s open %s" % (g, sum(cnt.values()), dict(cnt), opens), flush=True)
