"""XII-2 round 2 library (2026-12-12): square-segment model digits, core digits, Eisenstein helpers.  Std lib only."""
import math
from fractions import Fraction as Fr

def hcoef(a, c, u, v):
    L = u + v; h = {}
    for e, x in ((2 * L, a * a), (L + v, 2 * a * (c - a)), (2 * v, (c - a) ** 2), (L, -2 * a * c), (v, -2 * c * (c - a)), (0, c * c)):
        h[e] = h.get(e, 0) + x
    return h

def segments(u, v):
    """name -> (lo, hi, direction): positions lo <= l < hi; j = l - lo (up) or hi - 1 - l (down)."""
    L = u + v
    return {'bot': (0, v, 1), 'nbot': (v, min(2 * v, L), 1), 'ntop': (max(2 * v, L), L + v, -1), 'top': (L + v, 2 * L, -1)}

def seg_model(b, a, c, u, v, l):
    """model square digit at position l: returns (digit, Z, d, f0) with digit = 4Z + floor(d + (Z+f0)/M)."""
    m = b - 1; M = m // 4; h = hcoef(a, c, u, v)
    H = sum(x for e, x in h.items() if e <= l); E = sum(e * x for e, x in h.items() if e <= l)
    assert H % 4 == 0 and E % 4 == 0
    Hp, Ep = H // 4, E // 4
    th = Fr(-Hp, 4 * M); n0 = math.floor(th); f0 = th - n0
    Z = (Hp * (l + 1) - Ep + n0) % M; d = 4 * f0
    return 4 * Z + math.floor(d + (Z + f0) / M), Z, d, f0

def seg_exact(b, a, c, u, v, l):
    """the model digit computed as floor(b * frac(phi0)), phi0 = (sum_{e<=l} h_e (l+1-e))/m - H/m^2 (eps = 0)."""
    m = b - 1; h = hcoef(a, c, u, v)
    H = sum(x for e, x in h.items() if e <= l); S1 = sum(x * (l + 1 - e) for e, x in h.items() if e <= l)
    ph = Fr(S1, m) - Fr(H, m * m); y = ph - math.floor(ph)
    return math.floor(b * y), b * y - math.floor(b * y)

def core_digits(b):
    """M = 2P (P prime = 1 mod 3): the three p-odd digits [(x, t, p)] of the family."""
    import check
    return [(x, t, p) for x, t, p in check.fam1(b) if p % 2 == 1]

def cube_root_unity(P):
    for g in range(2, P):
        w = pow(g, (P - 1) // 3, P)
        if w != 1:
            assert (w * w + w + 1) % P == 0
            return w

def is_prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0: return False
        d += 2
    return True

def seg_digits(b, a, c, u, v, name, js):
    """model digits at positions j in js of one segment (same formula as seg_model, H and E computed once);
    returns (list of digits, d)."""
    m = b - 1; M = m // 4; h = hcoef(a, c, u, v); lo, hi, dr = segments(u, v)[name]
    lref = lo if dr == 1 else hi - 1
    H = sum(x for e, x in h.items() if e <= lref); E = sum(e * x for e, x in h.items() if e <= lref)
    Hp, Ep = H // 4, E // 4
    th = Fr(-Hp, 4 * M); n0 = math.floor(th); f0 = th - n0; d = 4 * f0
    out = []
    for j in js:
        l = lo + j if dr == 1 else hi - 1 - j
        Z = (Hp * (l + 1) - Ep + n0) % M
        out.append(4 * Z + math.floor(d + (Z + f0) / M))
    return out, d
