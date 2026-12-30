# Referee A, PR 286: direct weighted mean square on small shifted grids, from the printed definitions.
# window(xi,N,x,w) = [ceil(N x - xi), ceil(N(x+w) - xi)); weight_i = #J_i/#I; average = mean of e(R(u t^2 + v t^3)) over J_i.
# Exact rationals for grid, cuts, hypotheses and phases R t^2, R t^3 (reduced mod 1 exactly);
# e(x) by decimal Taylor series at 60 digits; powers by repeated multiplication.
# Error: each e(x) below 1e-55; each |S_i|^2 after <= 8 multiplications per factor and sums of < 200 terms
# below 1e-50; reported totals rounded to 12 significant digits, so the stated digits are exact.
import resource, sys
from fractions import Fraction as F
from math import ceil, floor
from decimal import Decimal as Dec, getcontext
try:
    resource.setrlimit(resource.RLIMIT_AS, (2 << 30, 2 << 30))
except Exception:
    pass
getcontext().prec = 60
PI = Dec("3.14159265358979323846264338327950288419716939937510582097494459")
PI2 = PI * PI

def e(x):  # x a Fraction, returns (cos 2 pi x, sin 2 pi x)
    x = x - floor(x)
    if x > F(1, 2):
        x -= 1
    th = 2 * PI * Dec(x.numerator) / Dec(x.denominator)
    c, s, term, n = Dec(1), Dec(0), Dec(1), 0
    while True:
        n += 1
        term = term * th / n
        if n % 4 == 1: s += term
        elif n % 4 == 2: c -= term
        elif n % 4 == 3: s -= term
        else: c += term
        if abs(term) < Dec(10) ** -58:
            break
    return (c, s)

def mul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

def conj(a):
    return (a[0], -a[1])

def powc(base, k):
    r = (Dec(1), Dec(0))
    b = base if k >= 0 else conj(base)
    for _ in range(abs(k)):
        r = mul(r, b)
    return r

def height(u, v):
    return max(abs(u), abs(v))

def win(xi, N, x, w):
    return range(ceil(N * x - xi), ceil(N * (x + w) - xi))

def H(m):
    return sum(F(1, n) for n in range(1, m + 1))

def run(K, m, N, xi, beta):
    w = F(1, 4 * m)
    R = beta * N
    # Grid and the short-window condition, exact
    assert R > 0 and N > 0 and w > 0 and m * w == F(1, 4) and N * w >= 2 and R / N <= 1 and 24 * K * w <= 1
    I = win(xi, N, F(1, 2), F(1, 4))
    cells = [win(xi, N, F(1, 2) + i * w, w) for i in range(m)]
    assert sum(len(c) for c in cells) == len(I) and all(len(c) > 0 for c in cells)
    assert set(j for c in cells for j in c) == set(I)
    P = [F(len(c), len(I)) for c in cells]
    assert sum(P) == 1 and max(P) <= 12 * w
    band = [(u, v) for u in range(-2 * K, 2 * K + 1) for v in range(-2 * K, 2 * K + 1) if K <= height(u, v) < 2 * K]
    assert len(band) == 12 * K * K - 4 * K
    E = {}  # per-frequency energy sum_i P_i |S_i|^2 (by_frequency order)
    Sq = [[None] * len(band) for _ in range(m)]
    for i, c in enumerate(cells):
        A = [e(R * ((jj + xi) / N) ** 2) for jj in c]
        Bc = [e(R * ((jj + xi) / N) ** 3) for jj in c]
        for k, (u, v) in enumerate(band):
            s = (Dec(0), Dec(0))
            for a, b in zip(A, Bc):
                t = mul(powc(a, u), powc(b, v))
                s = (s[0] + t[0], s[1] + t[1])
            n = Dec(len(c))
            Sq[i][k] = (s[0] * s[0] + s[1] * s[1]) / (n * n)
    # two orders
    by_i = sum(Dec(P[i].numerator) / Dec(P[i].denominator) * sum(Sq[i]) for i in range(m))
    by_p = sum(sum(Dec(P[i].numerator) / Dec(P[i].denominator) * Sq[i][k] for i in range(m)) for k in range(len(band)))
    assert abs(by_i - by_p) < Dec(10) ** -45
    # bounds: split_bound with exceptional set, and K*rate
    Hm = H(m)
    Rd = Dec(R.numerator) / Dec(R.denominator); wd = Dec(w.numerator) / Dec(w.denominator)
    Kd = Dec(K)
    Dd = Kd ** (Dec(1) / 3); Qd = Rd ** (Dec(1) / 3)
    Hd = Dec(Hm.numerator) / Dec(Hm.denominator)
    base = (2704 + 16224 * Hd) / (wd * wd * Rd * Kd)
    U = 36 * wd * (4 * Dd / (Rd * wd)) ** 2
    V = 36 * wd * (57 / (Qd * Dd) / wd) ** 2
    nexc = 0
    for (u, v) in band:
        if v != 0 and F(1, 4) <= F(-u, 3 * v) <= 1:
            X = beta * u * u / F(3 * v)
            d = min(X - floor(X), ceil(X) - X)
            nexc += d <= 2 * beta and d ** 3 * K <= 8
    split = len(band) * base + (len(band) - nexc) * U + nexc * V
    rate = (32448 + 194688 * Hd) / (wd * wd * Rd) + 6912 * Dd ** 5 / (wd * Rd * Rd) + 61406100 * PI2 / (wd * Qd * Qd)
    rhs = Kd * rate
    three = 12 * Kd * Kd * base + 12 * Kd * Kd * U + 525 * PI2 * Dd ** 5 * V
    assert abs(three - rhs) / rhs < Dec(10) ** -40
    assert by_i <= len(band) and by_i <= split <= rhs
    # also every truncated set: per-frequency energies against #S
    return by_i, len(band), nexc, split, rhs, len(I)

out = []
cases = 0
for K in (1, 2, 3):
    for dm in (0, 1):
        m = 6 * K + dm
        for N, xi in ((F(8 * m), F(0)), (10 * m + F(1, 3), F(7, 11)), (F(9 * m), F(-5, 3))):
            for beta in (F(1, 16), F(1, 2), F(1)):
                if beta * N <= 0:
                    continue
                r = run(K, m, N, xi, beta)
                cases += 1
                out.append("K=%d m=%d N=%s xi=%s beta=%s #I=%d mass=%.12E #band=%d #exc=%d split=%.6E rhs=%.6E mass/#band=%.6E" % (
                    K, m, N, xi, beta, r[5], r[0], r[1], r[2], r[3], r[4], r[0] / r[1]))
print("\n".join(out))
print("cases", cases, "all asserts passed")
