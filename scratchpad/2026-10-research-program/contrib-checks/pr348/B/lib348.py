"""Referee B, PR 348: own objects, written from the statements (not from the contributed check.py).

entry(j, r) = w_r * e(h*m*((b*(A+j)+r)/m)**q), m = b*B, e(t) = exp(2 pi i t).
Phases are computed in Decimal at PREC digits (the phase h*m*x^q reduced mod 1 there), then cos/sin by
Taylor series in Decimal, then rounded once to double. Sums over at most a few hundred terms are then taken in
double; the error bound is printed by each script.
"""
from decimal import Decimal as Dm, localcontext
from fractions import Fraction as F

PREC = 60
PI = Dm('3.141592653589793238462643383279502884197169399375105820974944592307816406286208998628')


def dec(x):
    x = F(x)
    with localcontext() as c:
        c.prec = PREC + 20
        return Dm(x.numerator) / Dm(x.denominator)


def dpow(x, q):
    """x > 0 Decimal, q a Fraction."""
    with localcontext() as c:
        c.prec = PREC + 20
        if q == F(3, 2):
            return x * x.sqrt()
        if q == 1:
            return +x
        return (x.ln() * Dm(q.numerator) / Dm(q.denominator)).exp()


def cos_sin_turns(theta):
    """(cos 2 pi theta, sin 2 pi theta) for a Decimal theta, to about PREC digits."""
    with localcontext() as c:
        c.prec = PREC + 20
        t = theta - theta.to_integral_value()          # |t| <= 1/2
        x = 2 * PI * t
        x2 = x * x
        eps = Dm(10) ** (-(PREC + 15))
        # cos
        term, s, k = Dm(1), Dm(1), 0
        while abs(term) > eps:
            k += 2
            term = -term * x2 / (k * (k - 1))
            s += term
        co = s
        term, s, k = +x, +x, 1
        while abs(term) > eps:
            k += 2
            term = -term * x2 / (k * (k - 1))
            s += term
        return co, s


def phase_frac(h, m, N, q):
    """frac(h*m*(N/m)^q) as a Decimal, h, m, N exact rationals, q Fraction."""
    with localcontext() as c:
        c.prec = PREC + 20
        x = dec(F(N) / F(m))
        ph = dec(h) * dec(m) * dpow(x, q)
        return ph - ph.to_integral_value(rounding='ROUND_FLOOR')


def wave_of_phase(h, m, N, q):
    co, si = cos_sin_turns(phase_frac(h, m, N, q))
    return complex(float(co), float(si))


def waves(b, B, A, h, q, n):
    """y[j][r] = e(h m ((b(A+j)+r)/m)^q), j < n, r < b (exact rationals in, doubles out)."""
    m = F(b) * F(B)
    return [[wave_of_phase(h, m, F(b) * (F(A) + j) + r, q) for r in range(b)] for j in range(n)]


def data_ok(b, B, A, h, q, n, L, w):
    return (q in (F(3, 2), F(2, 3)) and b > 0 and B > 0 and abs(h) >= 1 and L > 0
            and 32 * abs(F(h)) * L * L <= B and F(B) / 8 <= A and F(A) + n <= B
            and all(abs(x) <= 1 + 1e-15 for x in w))


def diameter(pts):
    """max over cuts 0 <= u <= v <= b of |pts[v] - pts[u]| (exhaustive); ties to the largest (u, v)."""
    best = (-1.0, -1, -1)
    for v in range(len(pts)):
        pv = pts[v]
        for u in range(v + 1):
            c = (abs(pv - pts[u]), u, v)
            if c > best:
                best = c
    return best[0], (best[1], best[2])


def prefix(row):
    p = [0j]
    for z in row:
        p.append(p[-1] + z)
    return p
