"""PR 152 referee A: own exact check of the window-ov construction.

Literal transcriptions of the pinned definitions (Basic.lean / Statements.lean, upstream 2c578d2):
rootLen, rootBound, len, dig, lowDigits, A_b (lengthRoots + DigitSumOK), commonTop, forcedDigits,
joinWindow, JoinPasses, JoinInput.  Standard library only.
"""
import sys
from fractions import Fraction
from itertools import product
from math import gcd


def to_digits(x, b):
    """Base-b digits of x, least significant first (Nat.digits; [] for 0)."""
    if x == 0:
        return []
    # divide and conquer
    pows = [b]
    while pows[-1] ** 2 <= x:
        pows.append(pows[-1] ** 2)

    def rec(v, k):  # exactly 2^k digits, padded
        if k == 0:
            return [v]
        hi, lo = divmod(v, pows[k - 1])
        return rec(lo, k - 1) + rec(hi, k - 1)

    out = rec(x, len(pows))
    while out and out[-1] == 0:
        out.pop()
    return out


def rootLen(b): return (b + 3) // 5
def rootBound(b): return (b - 2) // 5 + 1


def in_A(b, n):
    if not n < b ** rootBound(b):
        return False
    if len(to_digits(n * n, b)) + len(to_digits(n ** 3, b)) != b:
        return False
    return (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0


def commonTop(b, u, v, k):
    du, dv = to_digits(u, b), to_digits(v, b)
    if len(du) != len(dv):
        return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q:
            break
        out.append(p)
    return out[:k]


def low_digits(b, x, k):
    ds = to_digits(x % b ** k, b)
    return ds + [0] * (k - len(ds))


def window(b, x, y):
    L = rootLen(b); s = L // 2
    n = x * b ** s + y
    return low_digits(b, n ** 3 // b ** L, s)


def params(d):
    c = 10 * d + 1
    if c % 3 == 0:
        c += 2
    b = 30 * (c * (-(-2 * c // 30)) + 1)
    return c, b, b // 10


def enc(d, u, v):
    c, b, s = params(d)
    B = b ** s
    P = sum(ui * b ** (s - d - 2 - i) for i, ui in enumerate(u))
    f = b - 1 - b // 3 - sum(u) - c - d
    F = f * b ** (s - 4 * d - 8)
    x = B // 3 + P + F
    Y = sum(vi * b ** (d + 2 + i) for i, vi in enumerate(v)) + (d - sum(v)) * b ** (2 * d + 2)
    y = c + Y
    return P, f, F, x, Y, y


def param_checks(dmax):
    bs = {}
    for d in range(1, dmax + 1):
        c, b, s = params(d)
        L = rootLen(b)
        assert 10 * d < c and c % 3 and gcd(b, c) == 1 and b > 2 * c * c and b >= 360, d
        assert b % 30 == 0 and L == 2 * s and s == b // 10 and s >= 8 * d + 16, d
        assert rootBound(b) == L, d
        fmin, fmax = b - 1 - b // 3 - d - c - d, b - 1 - b // 3 - c - d
        assert 0 <= fmin and fmax < b, d
        assert s - 4 * d - 8 < s - 2 * d - 1, d       # F digit strictly below P digits
        assert c * c + 6 * c * d < b, d                # constant term below b
        assert 8 * c * d + 4 * d * d < c * c, d        # other coefficients below c^2
        assert 4 * d + 4 < s, d
        # closed-form fractional bound of the notes
        bound = Fraction(3 * c * c, b ** (d + 1)) + Fraction(6 * c * d, b - 1) + Fraction(4, b)
        assert bound < 1, d
        assert b not in bs, (d, bs.get(b))
        bs[b] = d
    print("parameter checks OK for d = 1 ..", dmax)


def pair_checks(d):
    c, b, s = params(d)
    L = rootLen(b); B = b ** s
    S = {c * c + 6 * c * i for i in range(1, d + 1)}
    vecs = list(product((0, 1), repeat=d))
    xs, ys = {}, {}
    for u in vecs:
        xs[u] = enc(d, u, (0,) * d)[3]
    for v in vecs:
        ys[v] = enc(d, (0,) * d, v)[5]
    X, Y = list(xs.values()), list(ys.values())
    # JoinInput
    assert len(set(X)) == len(X) and len(set(Y)) == len(Y)
    assert all(b ** (L - s - 1) <= x < b ** (L - s) for x in X) and all(y < B for y in Y)
    # digits of x and y: nonoverlapping, digit sum
    for u in vecs:
        assert sum(to_digits(xs[u], b)) == b - 1 - c - d
    for v in vecs:
        assert sum(to_digits(ys[v], b)) == c + d
    # commonTop of the interval ends depends on x only
    ctop = {}
    for u in vecs:
        x = xs[u]
        ctop[u] = (commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s),
                   commonTop(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))
    n_orth = n_pass = n_failfirst = 0
    worst = Fraction(0); maxtail = 0
    for u in vecs:
        for v in vecs:
            dot = sum(p * q for p, q in zip(u, v))
            P, f, F, x, Yv, y = enc(d, u, v)
            assert x == xs[u] and y == ys[v]
            n = x * B + y
            assert n % (b - 1) == 0 and n % b == c and gcd(n, b) == 1 and n % b ** 3 == c
            assert in_A(b, n)
            # Lean hypotheses of `full`
            H, R = divmod(P * y * y, B)
            assert 3 * x == B + 3 * P + 3 * F and (x * x) % B == 0
            assert 3 * B * (R + F * y * y) + y ** 3 < B * B and y * y + 3 * H < B
            W = n ** 3 // (B * B) % B
            assert W == y * y + 3 * H
            # the notes' fractional bound, pair by pair
            frac = Fraction(3 * (R + F * y * y), B) + Fraction(y ** 3, B * B)
            worst = max(worst, frac)
            bound = Fraction(3 * c * c, b ** (d + 1)) + Fraction(6 * c * d, b - 1) + Fraction(4, b)
            assert frac < bound
            # literal window
            w = window(b, x, y)
            assert len(w) == s
            assert sum(dg * b ** i for i, dg in enumerate(w)) == W
            assert w[0] == c * c + 6 * c * dot
            assert all(dg < c * c for dg in w[1:])
            assert all(dg == 0 for dg in w[4 * d + 5:])
            maxtail = max([maxtail] + w[1:])
            avoid = not (set(w) & S)
            assert avoid == (dot == 0) == (w[0] == c * c) == all(dg <= c * c for dg in w)
            # conjecture 4's own predicate
            fd = (low_digits(b, n * n, s) + low_digits(b, n ** 3, s) + ctop[u][0] + ctop[u][1])
            assert fd[1] == 0 and fd[2] == 0       # the author's failure: n^2 digits 1, 2 are zero
            nodup = len(set(fd)) == len(fd)
            passes = nodup and not (set(fd) & set(w))
            assert not passes
            n_orth += dot == 0
            n_pass += passes
    print(f"d={d} c={c} b={b} s={s} pairs={len(vecs)**2} orthogonal={n_orth} JoinPasses={n_pass} "
          f"max nonconstant window digit={maxtail} (c^2={c*c}, 8cd+4d^2={8*c*d+4*d*d}) "
          f"max frac={float(worst):.3e}", flush=True)


if __name__ == "__main__":
    param_checks(int(sys.argv[1]) if len(sys.argv) > 1 else 2000)
    for d in range(1, (int(sys.argv[2]) if len(sys.argv) > 2 else 6) + 1):
        pair_checks(d)
