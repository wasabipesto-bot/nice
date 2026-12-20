# Rigorous fixed-point interval arithmetic (integers only, outward rounding).
# An interval is a pair (lo, hi) of ints meaning [lo/SC, hi/SC].
from fractions import Fraction as F
from math import isqrt

PREC = 160
SC = 1 << PREC


def fdiv(a, b):  # floor(a/b), b>0
    return a // b


def cdiv(a, b):  # ceil(a/b), b>0
    return -((-a) // b)


def frac(q):
    q = F(q)
    return (fdiv(q.numerator * SC, q.denominator), cdiv(q.numerator * SC, q.denominator))


def add(a, b):
    return (a[0] + b[0], a[1] + b[1])


def sub(a, b):
    return (a[0] - b[1], a[1] - b[0])


def neg(a):
    return (-a[1], -a[0])


def mul(a, b):
    ps = [a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1]]
    return (fdiv(min(ps), SC), cdiv(max(ps), SC))


def div(a, b):
    assert b[0] > 0, "divisor must be positive"
    ps = [(a[0], b[0]), (a[0], b[1]), (a[1], b[0]), (a[1], b[1])]
    lo = min(F(x, y) for x, y in ps)
    hi = max(F(x, y) for x, y in ps)
    return (fdiv(lo.numerator * SC, lo.denominator), cdiv(hi.numerator * SC, hi.denominator))


def mulq(a, q):  # interval times exact rational q >= 0
    q = F(q)
    assert q >= 0
    return (fdiv(a[0] * q.numerator, q.denominator), cdiv(a[1] * q.numerator, q.denominator))


def pos(a):
    return (max(a[0], 0), max(a[1], 0))


def imin(a, b):
    return (min(a[0], b[0]), min(a[1], b[1]))


def imax(a, b):
    return (max(a[0], b[0]), max(a[1], b[1]))


def iroot_floor(n, k):
    if n <= 0:
        return 0
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x ** (k - 1)) // k
        if y >= x:
            break
        x = y
    while x ** k > n:
        x -= 1
    while (x + 1) ** k <= n:
        x += 1
    return x


def iroot_ceil(n, k):
    r = iroot_floor(n, k)
    return r if r ** k == n else r + 1


def root(a, k):  # k-th root of a nonnegative interval
    assert a[0] >= 0
    return (iroot_floor(a[0] * SC ** (k - 1), k), iroot_ceil(a[1] * SC ** (k - 1), k))


def sqrt(a):
    return root(a, 2)


def rootq(q, k):  # k-th root of exact rational q >= 0
    return root(frac(q), k)


def lo_f(a):
    return F(a[0], SC)


def hi_f(a):
    return F(a[1], SC)


def show(a, digits=9):
    return "[%.*f, %.*f]" % (digits, a[0] / SC, digits, a[1] / SC)


# ---------- constants ----------
def _atan_inv(x, terms):
    # alternating series for atan(1/x): partial sums bracket the value
    s = F(0)
    sums = []
    for k in range(terms):
        s += F((-1) ** k, (2 * k + 1) * x ** (2 * k + 1))
        sums.append(s)
    return sums


def _pi():
    a = _atan_inv(5, 80)
    b = _atan_inv(239, 30)
    # even-index partial sums are upper bounds, odd-index lower bounds
    a_lo, a_hi = a[-1] if len(a) % 2 == 0 else a[-2], a[-1] if len(a) % 2 == 1 else a[-2]
    b_lo, b_hi = b[-1] if len(b) % 2 == 0 else b[-2], b[-1] if len(b) % 2 == 1 else b[-2]
    lo = 16 * a_lo - 4 * b_hi
    hi = 16 * a_hi - 4 * b_lo
    assert lo < hi and hi - lo < F(1, 10 ** 100)
    return (fdiv(lo.numerator * SC, lo.denominator), cdiv(hi.numerator * SC, hi.denominator))


PI = _pi()


def _ln_ratio(u):
    # ln((1+u)/(1-u)) = 2 sum u^(2k+1)/(2k+1) for exact rational 0<=u<=1/3, as interval
    u = F(u)
    assert 0 <= u <= F(1, 3)
    ui = frac(u)
    u2 = mul(ui, ui)
    term = ui
    s = (0, 0)
    N = 70
    for k in range(N):
        s = add(s, (fdiv(term[0], 2 * k + 1), cdiv(term[1], 2 * k + 1)))
        term = mul(term, u2)
    # tail: sum_{k>=N} u^(2k+1)/(2k+1) <= u^(2N+1)/((2N+1)(1-u^2))
    tail = cdiv(term[1] * 9, (2 * N + 1) * 8)
    s = (s[0], s[1] + tail)
    return (2 * s[0], 2 * s[1])


LN2 = _ln_ratio(F(1, 3))


def log2q(z):
    # log2 of exact rational z >= 1
    z = F(z)
    assert z >= 1
    n = z.numerator.bit_length() - z.denominator.bit_length()
    if F(2) ** n > z:
        n -= 1
    if F(2) ** (n + 1) <= z:
        n += 1
    zp = z / F(2) ** n
    assert 1 <= zp < 2
    u = (zp - 1) / (zp + 1)
    ln = _ln_ratio(u)
    r = div(ln, LN2)
    return (r[0] + n * SC, r[1] + n * SC)


def sin_pi_abs(t):
    # |sin(pi t)| for exact rational t, as interval
    t = F(t)
    f = t - (t.numerator // t.denominator)
    tp = min(f, 1 - f)
    if tp == 0:
        return (0, 0)
    ylo = fdiv(PI[0] * tp.numerator, tp.denominator)
    yhi = cdiv(PI[1] * tp.numerator, tp.denominator)
    N = 34

    def terms(y, up):
        out = [y]
        y2 = (y * y) // SC if not up else cdiv(y * y, SC)
        t = y
        for k in range(1, N):
            if up:
                t = cdiv(t * y2, SC * (2 * k) * (2 * k + 1))
            else:
                t = fdiv(t * y2, SC * (2 * k) * (2 * k + 1))
            out.append(t)
        return out

    tl = terms(ylo, False)
    th = terms(yhi, True)
    # lower: end with a negative term (odd index); upper: end with positive (even index)
    lo = 0
    for k in range(N if N % 2 == 0 else N - 1):  # last index odd
        lo += tl[k] if k % 2 == 0 else -th[k]
    hi = 0
    for k in range(N if N % 2 == 1 else N - 1):  # last index even
        hi += th[k] if k % 2 == 0 else -tl[k]
    lo = max(lo, 0)
    hi = min(hi, SC)
    assert lo <= hi
    return (lo, hi)


if __name__ == "__main__":
    print("pi", show(PI, 30))
    print("ln2", show(LN2, 30))
    print("log2(10)", show(log2q(10), 30))
    print("sin(pi/6)", show(sin_pi_abs(F(1, 6)), 30))
    print("sin(pi*0.3)", show(sin_pi_abs(F(3, 10)), 30))
    print("sqrt2", show(rootq(2, 2), 30), "cbrt 2", show(rootq(2, 3), 30))
