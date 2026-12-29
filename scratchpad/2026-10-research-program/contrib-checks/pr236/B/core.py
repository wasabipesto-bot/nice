# PR 236 referee B: objects rebuilt from the recorded definitions (O §2, §3.4; C4.46-C4.49 as printed by the
# compile reports). Exact rationals. Standard library only. Written before reading the contributed check.py.
from fractions import Fraction as Fr
from math import gcd

LIMIT = 3_000_000  # bound on leaves of any single enumeration (asserted before enumerating)


class Setup:
    """p, R coprime; lower letters x (2r letters); words w = (w1, w2) modulo b^m."""

    def __init__(self, p, R, r, m):
        assert p >= 1 and R >= 1 and gcd(p, R) == 1
        self.p, self.R, self.r, self.m = p, R, r, m
        self.b = p * R
        self.Bm = self.b ** m
        self.cap = p // 2

    # --- roots (O §2): V_e = R^i (c y^e mod p^i), digits units first, square before cube
    def inverse(self, i):
        P = self.p ** i
        return pow(self.R ** i, -1, P) if P > 1 else 0

    def root(self, y, c=None):
        p, R, r, m, b = self.p, self.R, self.r, self.m, self.b
        i = r + m
        if c is None:
            c = self.inverse(i)
        V2 = R ** i * ((c * y ** 2) % p ** i)
        V3 = R ** i * ((c * y ** 3) % p ** i)
        x = []
        for t in range(r):
            x.append((V2 // b ** t) % b)
            x.append((V3 // b ** t) % b)
        w = ((V2 // b ** r) % self.Bm, (V3 // b ** r) % self.Bm)
        return tuple(x), w

    def digit(self, v, k):
        return (v // self.b ** k) % self.b

    def path(self, x, w):
        out = list(x)
        for k in range(self.m):
            out.append(self.digit(w[0], k))
            out.append(self.digit(w[1], k))
        return tuple(out)

    def shift(self, v, k, a):
        return (v + self.b ** k * self.R ** (self.m - k) * a) % self.Bm

    def turn(self, w, k, a, bb):
        return (self.shift(w[0], k, a), self.shift(w[1], k, bb))

    def avail(self, c):
        return self.p - 1 if c == 0 else self.p

    def used(self, d, n, c):
        return sum(1 for j in range(n) if d[j] % self.R == c)

    def fresh(self, d, n, z):
        return z != 0 and all(d[j] != z for j in range(n))

    def legal(self, d, n):
        return all(self.fresh(d, j, d[j]) for j in range(n))

    def under(self, d, n, cap=None, strict=False):
        cap = self.cap if cap is None else cap
        for c in range(self.R):
            q = self.used(d, n, c)
            if (q >= cap) if strict else (q > cap):
                return False
        return True

    def spare(self, d, n, c):
        return [z for z in range(self.b) if z % self.R == c and self.fresh(d, n, z)]

    # killed draw (C4.47 `odds`, `charge`, `draw`; factor p/(avail-q) if q < p//2, total division)
    def odds(self, d, n, z):
        if not self.fresh(d, n, z):
            return Fr(0)
        c = z % self.R
        q = self.used(d, n, c)
        if q < self.cap:
            den = self.avail(c) - q
            return Fr(self.p, den) if den > 0 else Fr(0)
        return Fr(0)

    def mass(self, d, n):
        if not self.legal(d, n):
            return Fr(0)
        out = Fr(1)
        for c in range(self.R):
            q = self.used(d, n, c)
            if q > self.cap:
                return Fr(0)
            ff = 1
            for t in range(q):
                ff *= self.avail(c) - t
            out *= Fr(self.p ** q, ff) if ff > 0 else Fr(0)  # descFactorial 0 -> total division 0
        return out

    # my continued draw: each letter uniform among the spare letters of its bin (counted directly)
    def rate_mine(self, d, u, z, whole_bin=False):
        c = z % self.R
        sp = self.spare(d, u, c)
        if z not in sp:
            return Fr(0)
        if whole_bin:  # mutant: the whole bin in the denominator
            return Fr(self.p, self.avail(c))
        return Fr(self.p, len(sp))

    def check_bin(self, x, w, k):
        """the p proposals at pair k run bijectively through one bin (both words)."""
        for s in (0, 1):
            zs = [self.digit(self.shift(w[s], k, a), k) for a in range(self.p)]
            assert len(set(zs)) == self.p and len({z % self.R for z in zs}) == 1
            for a in range(self.p):  # freeze: lower digits unchanged
                v = self.shift(w[s], k, a)
                assert v % self.b ** k == w[s] % self.b ** k


def enumerate_pairs(S, x, w, k, l, step):
    """Generic recursion over l pairs; step(x, w, k, a, b) -> (weight, w'). Returns list of (weight, final w)."""
    assert S.p ** (2 * l) <= LIMIT, "enumeration too large"
    out = [(Fr(1), w)]
    for t in range(l):
        nxt = []
        for wt, v in out:
            if wt == 0:
                continue
            for a in range(S.p):
                for bb in range(S.p):
                    g, v2 = step(x, v, k + t, a, bb)
                    if g != 0:
                        nxt.append((wt * g / (S.p * S.p), v2))
        out = nxt
    return out


def killed_step(S):
    def st(x, w, k, a, bb):
        w2 = S.turn(w, k, a, bb)
        d = S.path(x, w2)
        n = 2 * S.r + 2 * k
        return S.odds(d, n, d[n]) * S.odds(d, n + 1, d[n + 1]), w2
    return st


def free_step(S, cube_sees_square=True, whole_bin=False):
    def st(x, w, k, a, bb):
        w2 = S.turn(w, k, a, bb)
        d = S.path(x, w2)
        n = 2 * S.r + 2 * k
        g1 = S.rate_mine(d, n, d[n], whole_bin)
        if cube_sees_square:
            g2 = S.rate_mine(d, n + 1, d[n + 1], whole_bin)
        else:  # mutant: the square not removed for the cube
            g2 = S.rate_mine(d, n, d[n + 1], whole_bin)
        return g1 * g2, w2
    return st


def expect(S, x, w, k, l, step, f):
    """sum over final words of weight * f(path)."""
    return sum((wt * f(S.path(x, v)) for wt, v in enumerate_pairs(S, x, w, k, l, step)), Fr(0))


def payoff(seed, L, lo=-7, hi=7):
    """deterministic pseudo-random rational payoff of the first L letters (L=None: whole path)."""
    def f(d):
        key = d if L is None else d[:L]
        h = hash((seed,) + tuple(key)) & 0xFFFFFFFF
        return Fr(lo + (h % (hi - lo + 1)), 1 + (h >> 8) % 3)
    return f
