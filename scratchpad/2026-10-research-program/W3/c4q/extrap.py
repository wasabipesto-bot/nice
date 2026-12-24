"""C4Q [J] extrapolation: predicted log2 side of the largest zone rectangle inside a separated family, with the
single-entry rates of the random-digit model times a calibration factor measured by famrate.py.

Model (J): D(x) = dx independent uniform digits (dx = 2s - 2, the measured mean |D| is 2s - 1.7 to 2s - 2), alive iff
distinct; E(y) = 2s uniform digits, window = s uniform digits; y good iff E distinct and window avoids E;
|S(y)| = 2s + expected number of distinct window digits. Calibration: the measured shares divided by the model shares
at b = 120..210 (famrate_cal.out): x about 1.45, y about 0.45 (both taken as constants; J).
Sizes: exact family sizes of the best exponent vector of family.py (its liveness filters), and Proposition F (P = 3).
Prediction: max over z of min(log2 X, log2 Y), X = |Fx|/(b-1)*fi*ax*C(z,dx)/C(b,dx), Y = |Fy|/(b-1)*ay*C(b-z,sy)/C(b,sy),
fi = 0.8.
Usage: python3 -I extrap.py b1 b2 ...
"""
import sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from family import choices, params


def lg(x):
    return math.log2(x)


def lgC(n, k):
    if k < 0 or k > n:
        return float('-inf')
    return (math.lgamma(n + 1) - math.lgamma(k + 1) - math.lgamma(n - k + 1)) / math.log(2)


def lg_distinct(b, k):
    return sum(lg(1 - i / b) for i in range(k))


def predict(b, lfx, lfy, s):
    dx = 2 * s - 2
    lax = lg_distinct(b, dx) + lg(1.45)
    lay = lg_distinct(b, 2 * s) + s * lg(1 - 2 * s / b) + lg(0.45)
    sy = 2 * s + round(b * (1 - (1 - 1 / b) ** s))
    sy = min(sy, b)
    x0 = lfx - lg(b - 1) + lg(0.8) + lax
    y0 = lfy - lg(b - 1) + lay
    best = (float('-inf'), 0)
    for z in range(dx, b - sy + 1):
        best = max(best, (min(x0 + lgC(z, dx) - lgC(b, dx), y0 + lgC(b - z, sy) - lgC(b, sy)), z))
    return best


for b in map(int, sys.argv[1:]):
    L, s, e, B, U = params(b)
    ch = choices(b) if b < 400 else []
    out = f"b={b} s={s}"
    if ch:
        mn, nx, ny, Mx, My = ch[0]
        p, z = predict(b, lg(nx), lg(ny), s)
        out += f" best-family log2|Fx|={lg(nx):.0f} log2|Fy|={lg(ny):.0f} predicted log2 side={p:.1f} (z={z})"
    if b % 3 == 0 and (b // 3) % 3:
        Q = b // 3
        g = (s + e) // 2; h = s + e - g; gam = -(-(2 * s + e - g) // 2)
        lfx = h * lg(Q) - s * lg(3); lfy = s * lg(3) + (s - gam) * lg(Q)
        p, z = predict(b, lfx, lfy, s)
        out += f" | PropF(P=3) log2|Fx|={lfx:.0f} log2|Fy|={lfy:.0f} predicted={p:.1f}"
    print(out, flush=True)
