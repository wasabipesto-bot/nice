"""Referee B, PR 282: reproduce the counts that the contributed check.py reports (256 cases, 20,276 samples,
102 off, 154 on, 2 equalities, 42 empty, 8 singletons, 50 short radii), with own exact code.
The case list (parameters) is taken as data from the contribution; nothing of its code is used.
With argument 'sums' also evaluates |sum| over each window at 90 digits and compares with the bounds."""
import sys
from fractions import Fraction as F
from collections import Counter

SUMS = len(sys.argv) > 1 and sys.argv[1] == "sums"
if SUMS:
    src = open(sys.argv[2]).read().split("if __name__")[0]
    exec(src)                     # own nv_b.py helpers: ew, PI, dd, mod (decimal, 90 digits)


def fl(x): return x.numerator // x.denominator
def ce(x): return -((-x.numerator) // x.denominator)
def dist(x): return min(x - fl(x), ce(x) - x)


st = Counter(); worst = {}


def case(Dp, u, v, a, beta, w, offset, xi):
    K = F(Dp) ** 3; R = 1 / (K * a ** 3); N = R / beta
    c = F(-u, 3 * v); X = beta * u * u / (3 * v); delta = min(beta, F(1, Dp))
    # hypotheses, exact
    assert K <= max(abs(u), abs(v)) < 2 * K and F(1, 4) <= c <= 1
    assert beta <= 1 and 24 * beta * K * w * w <= delta and 96 * beta * K * w * w <= 1
    x = c + w * offset
    assert x - w <= c <= x + 2 * w
    off = dist(X) > 2 * delta
    st["cases"] += 1; st["off"] += off; st["on"] += not off; st["equality"] += dist(X) == 2 * delta
    st["large delta"] += delta >= F(1, 4)
    js = [j for j in range(ce(N * x - xi) - 3, ce(N * (x + w) - xi) + 3) if x <= (j + xi) / N < x + w]
    n = len(js); st["samples"] += n; st["empty"] += n == 0; st["single"] += n == 1
    st["short radius"] += N * a < 1
    st["Nw>=2"] += N * w >= 2
    st["negative index"] += bool(js) and js[0] < 0
    if js:
        ts = [(j + xi) / N for j in js]
        st["outside"] += not (ts[0] <= c <= ts[-1])
        st["at vertex"] += sum(t == c for t in ts); st["at left cut"] += sum(t - c == -a for t in ts)
        st["at right cut"] += sum(t - c == a for t in ts)
        left = [t for t in ts if t - c < -a]; right = [t for t in ts if t - c > a]
        st["both tails"] += bool(left and right); st["empty side"] += not left or not right
    if SUMS and js:
        re = im = D(0)
        for j in js:
            t = (j + xi) / N; p, q = ew(R * (u * t * t + v * t * t * t)); re += p; im += q
        val = mod(re, im)
        b = 1 + 28 * dd(N * a)
        worst["cubic"] = max(worst.get("cubic", D(0)), val / b)
        if off: worst["off"] = max(worst.get("off", D(0)), val / (4 / (PI * dd(delta))))
        if N * w >= 2:
            worst["near_cubic"] = max(worst.get("near_cubic", D(0)), (val / n) / (57 * dd(a) / dd(w)))
            if off: worst["near_off"] = max(worst.get("near_off", D(0)), (val / n) / (4 * Dp / dd(R * w)))


for sign in (-1, 1):
    for beta in (F(1, 10), F(1, 8), F(1, 6)):
        case(2, -12 * sign, 8 * sign, F(1, 36), beta, F(1, 16), F(-1, 2), F(0))
    for xi in (F(0), F(1, 2), F(19, 3), F(21, 2), F(-5, 7)):
        for offset in (F(-2), F(-1), F(-1, 2), F(0), F(1)):
            for u, v, a, beta in [(-12, 8, F(1, 2), F(1)), (-9, 12, F(1, 8), F(1, 10)),
                                  (-12, 4, F(1, 9), F(1, 4)), (-12, 8, F(1, 12), F(1, 10))]:
                case(2, sign * u, sign * v, a, beta, F(1, 64), offset, xi)
            case(1, -sign, sign, F(1, 4), F(1, 3), F(1, 32), offset, xi)

print("counts (own exact code, contributed case list):", dict(sorted(st.items())))
if SUMS:
    for k, r in sorted(worst.items()): print(f"largest |value|/bound for {k}: {r:.20E}")
