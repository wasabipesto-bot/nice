# Referee A: the root of Definitions 3.0 / 4.2 built from the definitions (own code).
import sys
sys.path.insert(0, '.')
from ra import *
from math import gcd

def base_consts(b):
    p = b - 1
    d = p if p % 2 else 2 * p
    ups = pow(2, -1, p) if p % 2 else 1
    return p, d, ups

def coeffs_from_strings(b, m, q, strings, lifts):
    """Definition 4.2. strings[l][i] in Z/p, l = 0..q. Returns C[i], Dm[i][j] (j = 1..q)."""
    p, d, ups = base_consts(b)
    c = [[(ups * strings[l][i]) % p for i in range(m)] for l in range(q + 1)]
    dd = [[0] * (q + 1) for _ in range(m)]
    for j in range(1, q + 1):
        acc = 0
        for i in range(m):
            acc += c[j][i] - c[j - 1][i]
            dd[i][j] = acc % p
    Dm = [[0] + [-2 * p + dd[i][j] for j in range(1, q + 1)] for i in range(m)]
    C = []
    for i in range(m):
        s = sum(dd[i - 1][j] for j in range(1, q + 1)) if i >= 1 else 0
        C.append(2 * p + ((c[0][i] - s) % p) + p * lifts[i])
    return C, Dm

def root_poly(b, m, q, V, x, C, Dm, Hc, Hplus):
    """n*d as a sparse polynomial {exponent: integer}.  x[1..q] offsets; Hplus = {tau: h_tau}."""
    p, d, ups = base_consts(b)
    poly = {}
    def add(e, c):
        poly[e] = poly.get(e, 0) + c
    # R*d = (B-1)(1+B^m) = B^(m+1) - B^m + B - 1
    add((m + 1) * V, 1); add(m * V, -1); add(V, 1); add(0, -1)
    for i in range(m):
        add(i * V, d * C[i])
        for j in range(1, q + 1):
            add(i * V + x[j], d * Dm[i][j])
    if Hc:
        add((m + 1) * V, d * Hc)
    for tau, h in Hplus.items():
        add((m + 1) * V + tau, d * h)
    return {e: c for e, c in poly.items() if c}

def state(i, l, m, q, C, Dm, Hc):
    """c_a(y) of Definition 3.2 for y in the state interval l (x_l < y < x_{l+1}), any integer a."""
    def s_le(a):   # s_a^{<= y}: constant term + offsets x_j < y, i.e. j <= l
        if 0 <= a <= m - 1:
            return C[a] + sum(Dm[a][j] for j in range(1, l + 1))
        if a == m + 1:
            return Hc
        return 0
    def s_gt(a):   # s_a^{> y}: offsets j > l
        if 0 <= a <= m - 1:
            return sum(Dm[a][j] for j in range(l + 1, q + 1))
        return 0
    return s_le(i) + s_gt(i - 1)
