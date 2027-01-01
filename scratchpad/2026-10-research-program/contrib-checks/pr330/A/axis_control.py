"""pr330 referee A: float controls (double precision; errors stated) for the averaging on the real integrand.

Axis modes k = (u, 0): |H^-1 sum_{h<H} e(h beta 2u t)|^2 = 1/H + (2/H^2) sum_{d=1}^{H-1} (H-d) cos(2 pi d theta t),
theta = 2 u beta, so Q = 4 int_[1/2,3/4] has the closed form below. Compare with int_0^1 L_n(x) dx computed by
Gauss-Legendre (20 nodes per unit, each L_n smooth) for n chosen as in `auxiliary` and for n = 2; and the
resonant case H = 2, beta = 1, k = (4, 0), n = 2 (C4.91's step condition fails: 16*H*beta*K = 128 > 8).
"""
from math import cos, sin, pi, ceil

LIMIT = 10**6


def pulse2(t, H, beta, u, v):
    ph = beta * (2 * u * t + 3 * v * t * t)
    re = sum(cos(2 * pi * h * ph) for h in range(H))
    im = sum(sin(2 * pi * h * ph) for h in range(H))
    return (re * re + im * im) / (H * H)


def Q_axis(H, beta, u):
    th = 2 * u * beta
    tot = 1 / H
    for d in range(1, H):
        w = 2 * pi * d * th
        tot += (2 / H**2) * (H - d) * 4 * (sin(w * 0.75) - sin(w * 0.5)) / w
    return tot


# Gauss-Legendre 20 nodes on [0,1] via Newton on Legendre polynomials
def gl(nn):
    xs, ws = [], []
    for k in range(1, nn + 1):
        x = cos(pi * (k - 0.25) / (nn + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for m in range(2, nn + 1):
                p0, p1 = p1, ((2 * m - 1) * x * p1 - (m - 1) * p0) / m
            dp = nn * (x * p1 - p0) / (x * x - 1)
            x -= p1 / dp
        xs.append((x + 1) / 2)
        ws.append(1 / ((1 - x * x) * dp * dp))
    return xs, ws


XS, WS = gl(20)


def L(n, x, args):
    return sum(pulse2((2 * n + j + x) / (4 * n), *args) for j in range(n)) / n


def avg(n, args, pieces=64):
    tot = 0.0
    for p in range(pieces):
        for x, w in zip(XS, WS):
            tot += w * L(n, (p + x) / pieces, args) / pieces
    return tot


for H, beta, u in ((2, 0.375, 1), (5, 0.3, 3), (7, 1.7, -2)):
    args = (H, beta, u, 0)
    K = abs(u)
    nstar = int(max(2, 4 * H * beta * K)) + 1
    q = Q_axis(H, beta, u)
    bound = 1 / H + 832 / (H * beta * K) ** 0.5
    for n in (nstar, 2):
        a = avg(n, args)
        print(f"axis H={H} beta={beta} u={u}: Q closed form {q:.15f}; int_0^1 L_n (n={n}) {a:.15f}; "
              f"diff {abs(a - q):.1e}; bound 1/H+832/sqrt(HbK) = {bound:.3f}")
res = (2, 1.0, 4, 0)
print(f"resonant H=2 beta=1 k=(4,0) n=2: L_2(0) = {L(2, 0.0, res):.15f}, int_0^1 L_2 = {avg(2, res):.15f}, "
      f"Q closed form = {Q_axis(2, 1.0, 4):.15f}")
# a mixed mode with a stationary point in I: k = (-2, 1), derivative -4 + 6t = 0 at t = 2/3
mix = (5, 0.75, -2, 1)
ref = sum(w * pulse2(0.5 + (p + x) / 256, *mix) for p in range(64) for x, w in zip(XS, WS)) / 256 * 4 / 1.0
ref = 4 * sum(w * pulse2(0.5 + 0.25 * (p + x) / 64, *mix) * 0.25 / 64 for p in range(64) for x, w in zip(XS, WS))
for n in (int(max(2, 4 * 5 * 0.75 * 2)) + 1, 2, 137):
    a = avg(n, mix)
    print(f"mixed k=(-2,1) H=5 beta=0.75: 4 int f (Gauss) {ref:.15f}; int_0^1 L_n (n={n}) {a:.15f}; diff {abs(a - ref):.1e}")
print("float controls: double precision; differences at the 1e-13 level or below count as agreement")
