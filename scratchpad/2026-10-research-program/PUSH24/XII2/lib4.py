"""XII-2 round 4: mixed G3-F bounds.  Std lib only."""
import math
from fractions import Fraction as Fr
from xlib import factor
from lib3 import t3_ok

def g3_bounds(M3):
    """list of (name, R) with every G3 digit's J <= R and K <= R + 6 (base with M3 = m/3, 3 not | M3)."""
    out = []; f = 0; Mp = M3
    while Mp % 2 == 0: Mp //= 2; f += 1
    fac = factor(Mp)
    for d in [1] + sorted(fac):
        # (a)/(b) of G3W: f = 0 odd-D walls; f >= 1 even-D walls (d = 1 only if f >= 2 is useful)
        s = 2 ** (f + 2) * d; sp = s * (-(-16 // s))
        if 9 * sp * sp <= 4 * M3:
            sig = Fr(M3, d) if f == 0 else Fr(2 * (Mp // d))
            e0 = 2 * d if f == 0 else 2 ** (f + 1) * d
            out.append(('G3W d=%d' % d, sig / 2 + e0 + sp))
        # (c) of G3W: f >= 1, odd d: odd S with X = 0 mod 2 M3/d, e0 = d, s = 4d, sigma = 2 M3/d
        if f >= 1 and d > 1:
            s = 4 * d; sp = s * (-(-16 // s))
            if 9 * sp * sp <= 4 * M3: out.append(('G3W(c) d=%d' % d, Fr(M3, d) + d + sp))
    for D in sorted(fac):
        if t3_ok(D, M3): out.append(('T3 D=%d' % D, Fr(-(-29 * M3 // 100))))
    for D, k in fac.items():
        if k >= 2 and D >= 37: out.append(('Q3 D=%d' % D, Fr(8 * M3, D) + 1))
    return out

def f_bounds(M4):
    """(name, R): every F(m) digit (t = +-1 or +-2) has J <= R, K <= R + 6, from PROOF.md Lemma W rows with odd D
    (valid for both t = +-1 here; t = +-2 digits exist only for M4 odd and the odd-D row is the same)."""
    out = [('W D=1', Fr(M4, 2) + math.sqrt(M4) + 5)]
    for d in sorted(p for p in factor(M4) if p % 2):
        if 64 * d * d <= M4: out.append(('W D=%d' % d, Fr(M4, 2 * d) + math.sqrt(M4) + 4 * d + 1))
    return out

def mix_closed(b):
    """True (with reason) iff Rg3 + Rf + 6 < L for the best bounds (12 | m, 9 not | m)."""
    m = b - 1; M3, M4 = m // 3, m // 4; L = -(-b // 5)
    g = min(g3_bounds(M3) + [("none", Fr(L))], key=lambda z: z[1]); f = min(f_bounds(M4), key=lambda z: z[1])
    return (g[1] + f[1] + 6 < L), g, f
