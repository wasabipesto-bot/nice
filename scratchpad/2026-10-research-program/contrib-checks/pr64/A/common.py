"""Referee A, PR 64: shared exact digit routines (own code, from the definitions in XII16 §1 / XII15 §2)."""
from fractions import Fraction as Fr
from math import isqrt, gcd


class Digit:
    def __init__(self, m, x):
        self.m, self.x, self.b = m, x, m + 1
        self.X = x**3
        self.q2, self.s = divmod(x*x, m)
        self.M = m // 4
        m_, = (m,)
        self.m2, self.m3 = m*m, m**3
        self.E = end_bar(m)

    # cube digit at position k (any integer): Z(k) = floor(b {F(k)/m}), F(k) = X C(k,2) + X k/m + X/m^2
    def Fnum(self, k):            # F(k) * m^2, an integer
        m, X = self.m, self.X
        return X*(k*(k-1)//2)*m*m + X*k*m + X

    def Fmod(self, k):            # F(k) mod m, as a Fraction in [0, m)
        return Fr(self.Fnum(k) % self.m3, self.m2)

    def cube(self, k):
        return (self.b*(self.Fnum(k) % self.m3)) // self.m3

    # square digit, high end: digit j >= 1 after the point of (x/m)^2 (definition)
    def sq_high(self, j):
        return (self.b*((self.x*self.x*pow(self.b, j-1, self.m2)) % self.m2)) // self.m2

    # square digit, low end: digit kappa >= 2 of the b-adic x^2/m^2 via XII15 Lemma A proof / [X5.1](a)
    def sq_low(self, kap):
        m, s, q2 = self.m, self.s, self.q2
        N = ((kap+1)*s - q2 - 1) % m
        return N + (1 if N >= s else 0)

    def sq(self, lam, p):
        return self.sq_high(p) if lam == 1 else self.sq_low(p)

    def find_square(self, lam, v):
        """positions p in [2, E-3] (unique if any) with square digit v at end lam; via the address formula."""
        m, s, q2, M = self.m, self.s, self.q2, self.M
        s4inv = pow(s//4, -1, M)
        res = []
        for a in (0, 1):
            N = v - a
            if not (0 <= N < m):
                continue
            if lam == 1:
                if (1 if N >= m - s else 0) != a: continue
                t = N - q2
                if t % 4: continue
                p = 1 + (t//4*s4inv) % M
            else:
                if (1 if N >= s else 0) != a: continue
                t = N + q2 + 1
                if t % 4: continue
                p = (t//4*s4inv) % M - 1
                if p < 0: p += M
            if 2 <= p <= self.E - 3 and self.sq(lam, p) == v:
                res.append(p)
        return res

    def in_cube_window(self, lam, k):
        return (2 <= k <= self.E - 5) if lam == 1 else (-self.E <= k <= -1)


def end_bar(m):
    """E = ceil(m/16 + 100 sqrt(m)) exactly."""
    q = isqrt(10000*m)
    base = Fr(m, 16)
    E0 = (m + 16*q)//16            # floor(m/16 + q) <= t
    for E in (E0, E0 + 1, E0 + 2):
        d = Fr(E) - base
        if d >= 0 and d*d >= 10000*m:
            return E
    raise AssertionError


def badic_digits(a, Q, b, n):
    """first n b-adic digits (from the bottom) of the rational a/Q, gcd(Q,b)=1 (recursion, definition)."""
    inv = pow(Q, -1, b)
    r, out = a, []
    for _ in range(n):
        d = (r*inv) % b
        out.append(d)
        r = (r - d*Q)//b
    return out


def real_digits(a, Q, b, n):
    """first n digits after the point of a/Q (0 <= a < Q), long division."""
    r, out = a, []
    for _ in range(n):
        r *= b
        out.append(r // Q)
        r %= Q
    return out
