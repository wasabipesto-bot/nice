# Referee A: Definition 6.1 (the high part) from the definitions; own code.
import sys
sys.path.insert(0, '.')
from ra import *
from root import *
from fractions import Fraction
from itertools import combinations_with_replacement as cwr

def collision_consts(b, P):
    p, d, ups = base_consts(b)
    L0 = d * d * ((p * p * pow(d * d, -1, b * b)) % (b * b))
    X = L0 ** 3
    h = P
    while b ** h <= 6 * X:
        h += P
    a = {}; r = {}
    for c in range(1, p + 1):
        a[c] = -((-c * b ** h) // (6 * X))
        r[c] = 6 * X * a[c] - c * b ** h
    return L0, X, h, a, r

def dvec(b, c):
    p = b - 1
    v = [0] * b
    if c < p:
        v[c + 1] += 1; v[c] -= 1; v[1] -= 1; v[0] += 1
    else:
        v[0] += 2; v[p] -= 1; v[1] -= 1; v[b - 5] += 1; v[b - 6] -= 1
    return v

class High:
    """Definition 6.1 with the proof's parameters."""
    def __init__(self, b, P, m, q, C, Dm, Hc, jmax, Atop, types):
        p, d, ups = base_consts(b)
        self.b, self.P, self.p, self.d = b, P, p, d
        self.L0, self.X, self.h, self.a, self.r = collision_consts(b, P)
        h = self.h
        A0 = Fraction(4, d) + sum(abs(c) for c in C) + sum(abs(Dm[i][j]) for i in range(m) for j in range(1, q + 1)) + Hc
        Amax = max(b ** (jmax + 1), self.L0 * b ** h)
        calA = 8 * (1 + A0) ** 3 * Amax ** 3 * b ** (h + 3 * P)
        w = P
        while not (b ** w > 2 * d ** 3 * calA):
            w += P
        self.w = w
        ns = len(types)
        self.ns = ns; self.types = types
        Z0 = w + 2 * h + 3 * P
        self.Z = {nu: Z0 * 4 ** (nu - 1) for nu in range(1, ns + 1)}
        Zmax = Z0 * 4 ** (max(ns, 1) - 1)
        need = w + 4 * h + 3 * Zmax + 3 * P
        G = -(-need // P) * P
        self.G = G
        self.code = {}
        for nu in range(1, ns + 1):
            E1, E2, E3 = 16 ** (3 * nu - 2), 16 ** (3 * nu - 1), 16 ** (3 * nu)
            self.code[('s', nu)] = E1 + E2 + E3
            self.code[('u', nu)] = 3 * E1
            self.code[('v', nu)] = 3 * E2
            self.code[('w', nu)] = 3 * E3
        self.code[('T', 0)] = 16 ** (3 * ns + 1)
        self.T = G * self.code[('T', 0)]
        self.Theta = 3 * self.T + 2 * w
        self.Atop = Atop
        assert Atop % (d * d) == 0 and 0 < Atop < b ** (jmax + 1)

    def monomials(self, eta):
        """list of (name, exponent, coefficient) of H+ for the setting eta = {nu: 0 or P}"""
        G, h = self.G, self.h
        out = [(('T', 0, ''), self.T, self.Atop)]
        for nu in range(1, self.ns + 1):
            c = self.types[nu - 1]
            s = G * self.code[('s', nu)]
            out.append((('u', nu, ''), G * self.code[('u', nu)], self.L0))
            out.append((('v', nu, ''), G * self.code[('v', nu)], self.L0))
            out.append((('w', nu, ''), G * self.code[('w', nu)] - h, self.L0 * self.a[c]))
            out.append((('s', nu, 'lo'), s - self.Z[nu], self.L0))
            out.append((('s', nu, 'up'), s + eta[nu], self.L0))
        return out

    def Hplus(self, eta):
        Hp = {}
        for name, e, c in self.monomials(eta):
            assert e > 0 and e % self.P == 0 and c > 0 and c % (self.d ** 2) == 0
            assert e not in Hp
            Hp[e] = c
        return Hp

def merge_close(sites, w):
    """merge consecutive sites closer than w into the lower one (coefficient a_low + a_up b^delta is done by caller's b).
    returns list of groups [(e, a), ...] of size >= 2"""
    groups = []
    cur = [sites[0]]
    for e, a in sites[1:]:
        if e - cur[-1][0] < w:
            cur.append((e, a))
        else:
            if len(cur) > 1: groups.append(cur)
            cur = [(e, a)]
    if len(cur) > 1: groups.append(cur)
    return groups
