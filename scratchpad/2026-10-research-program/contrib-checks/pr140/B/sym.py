"""PR 140 referee B: my own uniform certificates for the six odd listed digits (d = +-3, r = 1, 3, 5).

Family m = 972(2u+1) (u = (3^(j-5)-1)/2 gives m = 4*3^j), x = (m/6) r + d.  Every digit is floor(N/D) mod b with
N, D polynomials in u once the positions are affine in u:
  high square fracDig p : N = b x^2 (1 + (p-1) m),            D = m^2
  high cube   fracDig n : N = b x^3 (2 + 2km + k(k-1)m^2), k = n-1, D = 2 m^3
  low  y index i        : N = b x^2 (m (i+1) - 1),            D = m^2
  low  z index i        : as the cube with k = -i-1
(each identified numerically against ref.py's definitions-level digits first: mode 'id').
A family = (square position, cube position) affine in u with equal digits; found by my own search at one u,
extended by matching the slope at u+1..u+8, then Z(u) and the whole-turn counts are interpolated (degree <= 6) and
the two inequalities 0 <= N - D(Z + bQ) < D are proved for all u >= U0 by substituting u = U0 + w and checking that
every coefficient is >= 0 (resp. > 0 for the constant term).
"""
import sys
from fractions import Fraction as F
from math import gcd
sys.path.insert(0, '.')
from ref import hi_sq, hi_cu, lo_y, lo_z

# ---- polynomials in u: lists of Fractions, low degree first ----
def padd(a, b):
    n = max(len(a), len(b)); return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]
def pmul(a, b):
    r = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] += x * y
    return r
def pc(c): return [F(c)]
def pneg(a): return [-x for x in a]
def pev(a, u): return sum(c * u ** i for i, c in enumerate(a))
def pshift(a, U0):   # a(U0 + w) as a polynomial in w
    r = [F(0)]
    for c in reversed(a):
        r = padd(pmul(r, [F(U0), F(1)]), [c])
    return r
def interp(us, vs):  # Lagrange, exact
    r = [F(0)]
    for i, (ui, vi) in enumerate(zip(us, vs)):
        t = [F(vi)]
        for j, uj in enumerate(us):
            if j != i:
                t = pmul(t, [F(-uj, ui - uj), F(1, ui - uj)])
        r = padd(r, t)
    while len(r) > 1 and r[-1] == 0: r.pop()
    return r

U = [F(0), F(1)]
def M(): return padd(pmul(pc(1944), U), pc(972))
def X(r, d): return padd(pmul(padd(pmul(pc(324), U), pc(162)), pc(r)), pc(d))

def ND(kind, r, d, pos):
    """pos: polynomial (affine) in u; returns (N, D) polynomials"""
    m = M(); x = X(r, d); b = padd(m, pc(1)); x2 = pmul(x, x); x3 = pmul(x2, x)
    if kind == 'hs':
        return pmul(pmul(b, x2), padd(pc(1), pmul(padd(pos, pc(-1)), m))), pmul(m, m)
    if kind == 'ly':
        return pmul(pmul(b, x2), padd(pmul(m, padd(pos, pc(1))), pc(-1))), pmul(m, m)
    k = padd(pos, pc(-1)) if kind == 'hc' else padd(pneg(pos), pc(-1))
    inner = padd(padd(pc(2), pmul(pmul(pc(2), k), m)), pmul(pmul(k, padd(k, pc(-1))), pmul(m, m)))
    return pmul(pmul(b, x3), inner), pmul(pc(2), pmul(m, pmul(m, m)))

def num_digit(kind, m, x, p):
    return {'hs': hi_sq, 'hc': hi_cu, 'ly': lo_y, 'lz': lo_z}[kind](m, x, p)

def ident():
    """check the N/D forms against ref.py digits at small u and random positions"""
    bad = 0
    for u in (3, 7, 20):
        m = 972 * (2 * u + 1)
        for r in (1, 3, 5):
            for d in (3, -3):
                x = m // 6 * r + d
                for kind in ('hs', 'hc', 'ly', 'lz'):
                    for p in range(3, 400, 37):
                        N, D = ND(kind, r, d, pc(p))
                        n, dd = pev(N, u), pev(D, u)
                        v = (n.numerator // dd.numerator) % (m + 1)
                        if v != num_digit(kind, m, x, p): bad += 1
    print('ident: %d mismatches' % bad)

def prove(kind, r, d, pos, Zp, U0):
    """prove floor(N/D) mod b = Z(u) for all integer u >= U0, with Q interpolated; returns True/False and Q"""
    N, D = ND(kind, r, d, pos)
    us = list(range(U0, U0 + 9))
    qs = []
    for u in us:
        n, dd = pev(N, u), pev(D, u)
        fl = n.numerator // dd.numerator
        mm = 972 * (2 * u + 1)
        if fl % (mm + 1) != pev(Zp, u): return False, 'value mismatch at u=%d' % u
        qs.append((fl - pev(Zp, u)) // (mm + 1))
    Q = interp(us[:7], qs[:7])
    if any(c.denominator != 1 for c in Q): return False, 'Q not integral'
    if any(pev(Q, u) != q for u, q in zip(us, qs)): return False, 'Q not polynomial (degree > 6)'
    b = padd(M(), pc(1))
    base = padd(Zp, pmul(b, Q))
    E1 = padd(N, pneg(pmul(D, base)))               # >= 0
    E2 = padd(pmul(D, padd(base, pc(1))), pneg(N))  # > 0
    ok1, S1 = nonneg_from(E1, U0, strict=False)
    ok2, S2 = nonneg_from(E2, U0, strict=True)
    return ok1 and ok2, 'E1>=0 for u>=%d: %s (shift %s) ; E2>0: %s (shift %s)' % (U0, ok1, S1, ok2, S2)

def nonneg_from(E, U0, strict):
    """E (integral) >= 0 (> 0 if strict) for every integer u >= U0: find S with all coefficients of E(U0+S+w)
    >= 0 (constant > 0 if strict), then evaluate E exactly at every u in [U0, U0+S)"""
    E = [int(c) for c in E]
    for e in range(0, 23):
        S = 0 if e == 0 else 2 ** (e - 1)
        sh = pshift([F(c) for c in E], U0 + S)
        if all(c >= 0 for c in sh) and (not strict or sh[0] > 0):
            for u in range(U0, U0 + S):
                v = 0
                for c in reversed(E): v = v * u + c
                if v < 0 or (strict and v == 0): return False, 'fails at u=%d' % u
            return True, S
    return False, 'no shift <= 2^21'

def fmt(p):
    return ' + '.join('%s*u^%d' % (c, i) for i, c in enumerate(p) if c) or '0'

def family(r, d, end, u0, Fw, U0):
    """own search over structured cube positions n = J*u + floor(J/2) + f (= floor(J*m/1944) + f), 1 <= J <= 194,
    |f| <= Fw: square partner by inversion at u0 and at u0+1 (same J, f), slope of the square position
    gamma = p(u0+1) - p(u0) in [1, 194]; the affine pair is confirmed directly at u0+2 .. u0+8; yields families
    in order of J"""
    from cert import high_square_pos, low_square_idx
    def mx(u):
        m = 972 * (2 * u + 1); return m, m // 6 * r + d
    def partner(u, n):
        m, x = mx(u); bar = (m + 9) // 10
        if end == 'high':
            Z = hi_cu(m, x, n); p = high_square_pos(m, x, Z, 2)
        else:
            Z = lo_z(m, x, n); p = low_square_idx(m, x, Z, 0)
        return p if p is not None and p <= bar - 3 else None
    for J in range(1, 195):
        for f in range(-Fw, Fw + 1):
            al, be = J, J // 2 + f
            n0 = al * u0 + be
            if n0 < 3: continue
            p0 = partner(u0, n0)
            if p0 is None: continue
            p1 = partner(u0 + 1, n0 + al)
            if p1 is None: continue
            ga = p1 - p0
            if not 1 <= ga <= 194: continue
            de = p0 - ga * u0
            good = True; zs = []
            for u in range(u0, u0 + 9):
                mm, xx = mx(u); nn, pp = al * u + be, ga * u + de
                if end == 'high':
                    zc, zq = hi_cu(mm, xx, nn), hi_sq(mm, xx, pp)
                else:
                    zc, zq = lo_z(mm, xx, nn), lo_y(mm, xx, pp)
                if zc != zq: good = False; break
                zs.append(zc)
            if not good: continue
            Zp = interp(list(range(u0, u0 + 7)), zs[:7])
            if any(c.denominator != 1 for c in Zp) or any(pev(Zp, u) != z for u, z in zip(range(u0, u0 + 9), zs)):
                continue
            yield (al, be, ga, de, Zp)

def run(U0=9841, u0=9841, Nscan=40, maxc=200):
    for r in (1, 3, 5):
        for d in (-3, 3):
            for end in ('high', 'low'):
                ck, sk = ('hc', 'hs') if end == 'high' else ('lz', 'ly')
                done = False; tried = 0
                for al, be, ga, de, Zp in family(r, d, end, u0, Nscan, U0):
                    tried += 1
                    if tried > maxc: break
                    def okpos(sl, ic):
                        return 0 <= sl and 10 * sl < 1944 and 10 * (sl * U0 + ic + 4) <= 972 * (2 * U0 + 1) and sl * U0 + ic >= 3
                    if not (okpos(al, be) and okpos(ga, de)): continue
                    okc, mc = prove(ck, r, d, [F(be), F(al)], Zp, U0)
                    oks, ms = prove(sk, r, d, [F(de), F(ga)], Zp, U0)
                    print('r=%d d=%+d %s: cube pos %d*u%+d, square pos %d*u%+d, label %s | cube %s %s | square %s %s'
                          % (r, d, end, al, be, ga, de, fmt(Zp), okc, mc, oks, ms), flush=True)
                    if okc and oks:
                        print('   PROVED for all u >= %d' % U0, flush=True); done = True; break
                if not done:
                    print('r=%d d=%+d %s: NOT PROVED (%d candidate families tried, |f| <= %d)' % (r, d, end, tried, Nscan), flush=True)

if __name__ == '__main__':
    if sys.argv[1] == 'id':
        ident()
    elif sys.argv[1] == 'run':
        run(*(int(a) for a in sys.argv[2:]))
