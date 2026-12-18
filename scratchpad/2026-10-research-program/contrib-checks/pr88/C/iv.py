"""Referee C (pr88): directed-rounding helpers in Decimal. Own code.

Every quantity is a pair (lo, hi) of Decimals with lo <= true <= hi.
UP/DN are contexts that round toward +inf / -inf.  sqrt and the sine
series are done at higher precision and widened by an explicit margin.
"""
from decimal import Decimal as D, Context, ROUND_CEILING, ROUND_FLOOR, ROUND_HALF_EVEN, setcontext
setcontext(Context(prec=90, rounding=ROUND_HALF_EVEN))  # operators never used for bounds; high prec as a guard
from fractions import Fraction as Fr

PREC = 45
UP = Context(prec=PREC, rounding=ROUND_CEILING)
DN = Context(prec=PREC, rounding=ROUND_FLOOR)
HI = Context(prec=PREC + 25, rounding=ROUND_HALF_EVEN)
EPS = D(10) ** -(PREC - 3)          # widening margin, far above any rounding error

# pi to 50 places, checked below against Machin in exact rationals.
_PI = "3.14159265358979323846264338327950288419716939937510"
PI_LO = DN.subtract(DN.plus(D(_PI)), D(10) ** -44)
PI_HI = UP.add(UP.plus(D(_PI)), D(10) ** -44)


def _check_pi():
    def atan_inv(n, k):
        return sum(Fr((-1) ** i, (2 * i + 1) * n ** (2 * i + 1)) for i in range(k))
    # alternating series: k terms; even k gives a lower bound, odd an upper bound for each arctan
    lo = 16 * atan_inv(5, 40) - 4 * atan_inv(239, 21)
    hi = 16 * atan_inv(5, 41) - 4 * atan_inv(239, 20)
    assert Fr(PI_LO) < lo < hi < Fr(PI_HI) or (Fr(PI_LO) <= lo and hi <= Fr(PI_HI)), (float(lo), float(hi))
    assert hi - lo < Fr(1, 10 ** 50)
_check_pi()


def fr_lo(q):
    q = Fr(q)
    return DN.divide(D(q.numerator), D(q.denominator))


def fr_hi(q):
    q = Fr(q)
    return UP.divide(D(q.numerator), D(q.denominator))


def sqrt_lo(x):
    return DN.subtract(HI.sqrt(x), EPS)


def sqrt_hi(x):
    return UP.add(HI.sqrt(x), EPS)


def root_hi(x, k):
    """upper bound of x**(1/k), x >= 0 Decimal"""
    if x == 0:
        return D(0)
    y = HI.power(x, HI.divide(D(1), D(k)))
    y = UP.add(y, EPS)
    assert UP.power(y, k) >= x
    return y


def root_lo(x, k):
    if x == 0:
        return D(0)
    y = HI.power(x, HI.divide(D(1), D(k)))
    y = DN.subtract(y, EPS)
    assert DN.power(y, k) <= x
    return y


def _sin_series(x):
    # x in [0, 1.6]; returns value with abs error < 1e-60
    s = D(0)
    t = x
    k = 1
    x2 = HI.multiply(x, x)
    while True:
        s = HI.add(s, t)
        t = HI.divide(HI.multiply(HI.minus(t), x2), D((k + 1) * (k + 2)))
        k += 2
        if HI.abs(t) < D(10) ** -62:
            break
    return s


def abs_sin_pi(q):
    """(lo, hi) for |sin(pi q)|, q a Fraction"""
    q = Fr(q) % 2
    if q >= 1:
        q -= 1
    if q > Fr(1, 2):
        q = 1 - q
    if q == 0:
        return D(0), D(0)
    if q == Fr(1, 2):
        return D(1), D(1)
    xl = DN.multiply(PI_LO, fr_lo(q))
    xh = UP.multiply(PI_HI, fr_hi(q))
    lo = DN.subtract(_sin_series(xl), EPS)
    hi = UP.add(_sin_series(xh), EPS)
    return max(lo, D(0)), min(hi, D(1))


# monotone helpers on nonnegative pairs
def mul(a, b):
    return DN.multiply(a[0], b[0]), UP.multiply(a[1], b[1])


def add(a, b):
    return DN.add(a[0], b[0]), UP.add(a[1], b[1])


def div(a, b):  # a >= 0, b > 0
    return DN.divide(a[0], b[1]), UP.divide(a[1], b[0])


def const(q):
    return fr_lo(q), fr_hi(q)


def sub(a, b):
    return DN.subtract(a[0], b[1]), UP.subtract(a[1], b[0])


PI = (PI_LO, PI_HI)
PI2 = mul(PI, PI)


def trap_coef(w, h, n):
    """|U_hat(n)| for the trapezoid of mean w, smoothing h (Fractions), n != 0"""
    s1 = abs_sin_pi(w * n)
    s2 = abs_sin_pi(h * n)
    num = mul(s1, s2)
    den = mul(PI2, const(h * n * n))
    return div(num, den)


def coefs(w, h, N):
    return [None] + [trap_coef(w, h, n) for n in range(1, N + 1)]


def isqrt_pair(n):
    return sqrt_lo(D(n)), sqrt_hi(D(n))


def norms(w, h, N=4096, x=None):
    """u = sum_{n != 0} |U_hat(n)|, D1 = sum sqrt|n| |U_hat(n)| as (lo, hi); hi includes the tails
    2/(pi^2 h N), 4/(pi^2 h sqrt N); lo is the truncated sum."""
    if x is None:
        x = coefs(w, h, N)
    ulo = uhi = dlo = dhi = D(0)
    for n in range(1, N + 1):
        ulo = DN.add(ulo, x[n][0]); uhi = UP.add(uhi, x[n][1])
        s = isqrt_pair(n)
        dlo = DN.add(dlo, DN.multiply(x[n][0], s[0])); dhi = UP.add(dhi, UP.multiply(x[n][1], s[1]))
    ulo = DN.multiply(2, ulo); uhi = UP.multiply(2, uhi); dlo = DN.multiply(2, dlo); dhi = UP.multiply(2, dhi)
    tu = UP.divide(D(2), DN.multiply(PI2[0], fr_lo(h * N)))
    td = UP.divide(D(4), DN.multiply(PI2[0], DN.multiply(fr_lo(h), sqrt_lo(D(N)))))
    return (ulo, UP.add(uhi, tu)), (dlo, UP.add(dhi, td)), x


def ppm(x):
    return float(x) * 1e6
