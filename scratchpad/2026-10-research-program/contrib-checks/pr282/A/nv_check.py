"""Referee A, pull request 282: own exact checks of the near-vertex statements.

Hypotheses and cuts in exact rationals (fractions.Fraction); each term e(phase) evaluated
by Taylor series in decimal at 70 digits after an exact reduction of the phase mod 1.
Error of one term below 1e-60, of a sum of n terms below n*1e-60 (n <= MAXN below).
Standard library only. Size limits: MAXN samples per case, MAXTOTAL samples in all.
"""
import sys
from fractions import Fraction as F
from decimal import Decimal, getcontext
from math import floor, ceil, isqrt
from collections import Counter

getcontext().prec = 70
MAXN = 20000
MAXTOTAL = 1000000
total = 0


def dpi():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    def atan_inv(x):
        x = Decimal(x)
        s, p, k, sign = Decimal(0), 1 / x, 1, 1
        x2 = x * x
        while True:
            t = p / k
            if t < Decimal(10) ** -75:
                break
            s += sign * t
            p /= x2
            k += 2
            sign = -sign
        return s
    return 16 * atan_inv(5) - 4 * atan_inv(239)


PI = dpi()
EPS = Decimal(10) ** -60


def cis(fr):
    """(cos, sin) of 2*pi*fr, fr a Fraction; exact reduction to [-1/2, 1/2)."""
    fr = fr - floor(fr + F(1, 2))
    th = 2 * PI * Decimal(fr.numerator) / Decimal(fr.denominator)
    c, s = Decimal(0), Decimal(0)
    term, k = Decimal(1), 0
    while abs(term) > Decimal(10) ** -72 or k < 4:
        if k % 4 == 0:
            c += term
        elif k % 4 == 1:
            s += term
        elif k % 4 == 2:
            c -= term
        else:
            s -= term
        k += 1
        term = term * th / k
    return c, s


def absum(js, R, N, xi, u, v):
    global total
    total += len(js)
    if len(js) > MAXN or total > MAXTOTAL:
        sys.exit("size limit")
    cr, ci = Decimal(0), Decimal(0)
    for j in js:
        t = (j + xi) / N
        c, s = cis(R * (u * t * t + v * t ** 3))
        cr += c
        ci += s
    return (cr * cr + ci * ci).sqrt()


def dist_int(x):
    return min(x - floor(x), ceil(x) - x)


stats = Counter()
worst = Counter()


def ratio(name, lhs, rhs):
    r = lhs / rhs
    if r > worst[name]:
        worst[name] = r
    if lhs > rhs + EPS * 100000:
        print("FAIL", name, lhs, rhs)
        stats["FAIL"] += 1


def Dd(x):
    return Decimal(x.numerator) / Decimal(x.denominator)


def near_case(D, u, v, a, beta, w, off_w, xi, tag):
    """The NVNear setting: J = [x, x+w), x = c + off_w*w. All hypotheses checked exactly."""
    K = F(D) ** 3
    R = 1 / (K * a ** 3)
    N = R / beta
    c = F(-u, 3 * v)
    X = beta * u * u / (3 * v)
    delta = min(beta, F(1, D))
    assert K <= max(abs(u), abs(v)) < 2 * K and F(1, 4) <= c <= 1 and v != 0
    assert 0 < beta <= 1 and R * K * a ** 3 == 1
    assert 96 * beta * K * w * w <= 1 and 24 * beta * K * w * w <= delta
    x = c + off_w * w
    assert x - w <= c <= x + 2 * w
    lo = floor(N * x - xi) - 3
    hi = ceil(N * (x + w) - xi) + 3
    js = [j for j in range(lo, hi) if x <= (j + xi) / N < x + w]
    n = len(js)
    assert abs(n - N * w) < 1
    assert js == list(range(js[0], js[-1] + 1)) if js else True
    resonant = dist_int(X) <= 2 * delta
    stats[tag + " cases"] += 1
    stats[tag + " samples"] += n
    stats[tag + " off"] += not resonant
    stats[tag + " on"] += resonant
    stats[tag + " equality in (3)"] += dist_int(X) == 2 * delta
    stats[tag + " empty"] += n == 0
    stats[tag + " single"] += n == 1
    stats[tag + " Na<1"] += N * a < 1
    stats[tag + " vertex outside sample span"] += n > 0 and not ((js[0] + xi) / N <= c <= (js[-1] + xi) / N)
    if delta >= F(1, 4):
        assert resonant
    for j in js:
        t = (j + xi) / N
        assert abs(t - c) <= 2 * w
        # derivative identity, exact: beta(2ut+3vt^2) = -X + 3 beta v (t-c)^2
        assert beta * (2 * u * t + 3 * v * t * t) == -X + 3 * beta * v * (t - c) ** 2
        assert 2 * u + 6 * v * t == 6 * v * (t - c)
        stats[tag + " at vertex"] += t == c
        stats[tag + " at a cut"] += abs(t - c) == a
    left = [j for j in js if (j + xi) / N <= c]
    right = [j for j in js if (j + xi) / N > c]
    stats[tag + " an empty side"] += (not left) or (not right)
    total_abs = absum(js, R, N, xi, u, v)
    na = N * a
    ratio("cubic 1+28Na", total_abs, 1 + 28 * Dd(na))
    if not resonant:
        b = floor(-X)
        for side in (left, right):
            for j in side:   # speed at samples lies in the one strip
                t = (j + xi) / N
                sp = beta * (2 * u * t + 3 * v * t * t)
                assert b + delta < sp < b + 1 - delta
            ratio("off one side 2/(pi d)", absum(side, R, N, xi, u, v), 2 / (PI * Dd(delta)))
        ratio("off 4/(pi d)", total_abs, 4 / (PI * Dd(delta)))
    if na >= 2:
        L = [j for j in js if (j + xi) / N < c - a]
        U = [j for j in js if (j + xi) / N > c + a]
        M = [j for j in js if c - a <= (j + xi) / N <= c + a]
        assert len(M) <= 1 + 2 * na
        for side in (L, U):
            if side:
                ratio("outer 13Na", absum(side, R, N, xi, u, v), 13 * Dd(na))
    else:
        assert 2 * w <= a
    if N * w >= 2:
        assert na >= 2 and 2 * n >= N * w
        ratio("near_cubic 57a/w", total_abs / n, 57 * Dd(a / w))
        if not resonant:
            ratio("near_off 4d/(Rw)", total_abs / n, 4 * D / Dd(R * w))


def general_case(K, u, v, a, N, ws, xi, tag):
    """`cubic` and `off_resonance` on arbitrary consecutive sets within 2w of c (c anywhere)."""
    R = 1 / (K * a ** 3)
    beta = R / N
    c = F(-u, 3 * v)
    X = beta * u * u / (3 * v)
    assert K <= 3 * abs(v) and abs(v) <= 2 * K
    w = ws
    assert 96 * beta * K * w * w <= 1
    lo = ceil(N * (c - 2 * w) - xi)
    hi = floor(N * (c + 2 * w) - xi)
    full = list(range(lo, hi + 1))
    for j in full:
        assert abs((j + xi) / N - c) <= 2 * w
    subsets = [full, [], full[:1], full[-1:], full[: len(full) // 3], full[len(full) // 2:]]
    for s in subsets:
        stats[tag + " sets"] += 1
        stats[tag + " empty"] += not s
        stats[tag + " single"] += len(s) == 1
        S = absum(s, R, N, xi, u, v)
        ratio("cubic(general) 1+28Na", S, 1 + 28 * Dd(N * a))
        # off_resonance with the largest delta allowed by 24 beta K w^2 <= delta that is off (3)
        delta = 24 * beta * K * w * w
        if delta > 0 and dist_int(X) > 2 * delta:
            stats[tag + " off sets"] += 1
            ratio("off(general) 4/(pi d)", S, 4 / (PI * Dd(delta)))


if __name__ == "__main__":
    # Family 1: the parameter list stated in the contribution's controls, rebuilt here.
    for sign in (-1, 1):
        for beta in (F(1, 10), F(1, 8), F(1, 6)):
            near_case(2, -12 * sign, 8 * sign, F(1, 36), beta, F(1, 16), F(-1, 2), F(0), "ctl")
        for xi in (F(0), F(1, 2), F(19, 3), F(21, 2), F(-5, 7)):
            for off in (F(-2), F(-1), F(-1, 2), F(0), F(1)):
                for u, v, a, beta in [(-12, 8, F(1, 2), F(1)), (-9, 12, F(1, 8), F(1, 10)),
                                      (-12, 4, F(1, 9), F(1, 4)), (-12, 8, F(1, 12), F(1, 10))]:
                    near_case(2, sign * u, sign * v, a, beta, F(1, 64), off, xi, "ctl")
                near_case(1, -sign, sign, F(1, 4), F(1, 3), F(1, 32), off, xi, "ctl")
    # Family 2: own NVNear cases, D = 3 (K = 27), vertices at 1/4, 1 and inside, both signs.
    for sign in (-1, 1):
        for (u, v) in [(-27, 36), (-30, 40), (-45, 30), (-40, 40), (-50, 50), (-27, 27), (-51, 17), (-30, 10)]:
            c = F(-u, 3 * v)
            if not (F(1, 4) <= c <= 1):
                continue
            for beta in (F(1, 7), F(2, 9), F(1, 30)):
                for a in (F(1, 20), F(1, 45)):
                    K = 27
                    w = F(1, 100)
                    while 24 * beta * K * w * w > min(beta, F(1, 3)) or 96 * beta * K * w * w > 1:
                        w /= 2
                    for off in (F(-2), F(-1), F(1, 3), F(1)):
                        for xi in (F(3, 7),):
                            near_case(3, sign * u, sign * v, a, beta, w, off, xi, "own")
    # Family 3: general consecutive sets, vertex anywhere (also outside I), short radii.
    for sign in (-1, 1):
        for K, u, v in [(F(1), 1, 1), (F(8), 5, 7), (F(8), -40, 3), (F(5, 2), 0, 2), (F(64), 100, -30)]:
            for a in (F(1, 2), F(1, 10), F(1, 40)):
                for N in (F(7, 2), F(50), F(400)):
                    R = 1 / (K * a ** 3)
                    beta = R / N
                    w0 = 1 / (96 * beta * K)
                    w = F(isqrt(floor(w0 * 10 ** 12)), 10 ** 6)
                    if w <= 0 or N * 4 * w > 6000:
                        continue
                    general_case(K, sign * u, sign * v, a, N, w, F(1, 3), "gen")
    for k in sorted(stats):
        print(k, stats[k])
    for k in sorted(worst):
        print("largest ratio", k, round(float(worst[k]), 6))
    print("total samples", total, "FAIL" if stats["FAIL"] else "no failure")
