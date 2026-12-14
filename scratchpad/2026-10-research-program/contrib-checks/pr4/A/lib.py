"""Referee A (PR4) own library: exact digit formulas of two-run words, written independently
of the contribution's check.py.  Standard library only."""
from fractions import Fraction
from math import gcd, comb


def word_value(a, c, u, v, b):
    m = b - 1
    L = u + v
    mn = a * b**L + (c - a) * b**v - c
    assert mn % m == 0
    return mn // m


def digits(N, b, length=None):
    """Low-first digits of N in base b, divide and conquer."""
    if N == 0:
        return [0] * (length or 1)
    pw = [b]
    while pw[-1] * pw[-1] <= N:
        pw.append(pw[-1] * pw[-1])

    def rec(x, k, out):
        # x < b**(2**(k+1)); emits exactly 2**(k+1) digits
        if k < 0:
            out.append(x)
            return
        hi, lo = divmod(x, pw[k])
        rec(lo, k - 1, out)
        rec(hi, k - 1, out)
    out = []
    k = len(pw) - 1
    hi, lo = divmod(N, pw[k])
    rec(lo, k - 1, out)
    while hi:
        hi, d = divmod(hi, b)
        out.append(d)
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    if length is not None:
        out += [0] * (length - len(out))
    return out


def coeffs(a, c, u, v, p):
    """Z_e with (m n)^p = sum Z_e b^e as a dict exponent -> integer (exponents may carry 0)."""
    L = u + v
    terms = [(L, a), (v, c - a), (0, -c)]
    Z = {0: 1}
    for _ in range(p):
        new = {}
        for e, z in Z.items():
            for f, y in terms:
                new[e + f] = new.get(e + f, 0) + z * y
        Z = new
    return Z


def junctions(u, v, p):
    L = u + v
    return sorted({i * L + j * v for i in range(p + 1) for j in range(p + 1 - i)})


def moments(Z, k):
    X = sum(z for e, z in Z.items() if e > k)
    U = sum(e * z for e, z in Z.items() if e > k)
    P = sum(z * comb(e - k - 1, 2) for e, z in Z.items() if e > k)
    return X, U, P


def phase_F(Z, k, m, p):
    """F_p(k) of (1) as a Fraction."""
    X, U, P = moments(Z, k)
    if p == 2:
        return Fraction(X, m) + U - (k + 1) * X
    return P + Fraction(U - (k + 1) * X, m) + Fraction(X, m * m)


def label_from_F(F, m):
    b = m + 1
    fr = (F / m) % 1
    return (fr * b).__floor__(), fr == 0
