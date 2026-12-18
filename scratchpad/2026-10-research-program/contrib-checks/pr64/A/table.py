"""Referee A, PR 64: §4 (R = 1, 7) recomputed.
Part 1: the m-independent interval criterion of §4.1 (own implementation), every case, with margins.
Part 2: at real moduli m >= 1e16 (two per case), an explicit square-cube collision inside the end window,
        found by my own sweep (closed-form lift from F mod m, bisection) and verified digit by digit.
Usage: python3 -I table.py R [mexp ...]"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import Digit


def cases(R):
    for h in range(1, 2*R, 2):
        if gcd(h, R) != 1: continue
        for e in (-1, 1):
            for P0 in range(1, 8*R**3 + 1):
                y = h*P0 + e
                if (y*y + e*y + 1) % R == 0:
                    yield h, e, P0


def residues(R, h, e, P):
    m = 4*R*P; y = h*P + e; x = 2*y
    B, s = divmod(x*x, m)
    X = x**3
    assert (X - 8*e) % (2*m) == 0
    A = (X - 8*e)//(2*m)
    assert A % 2 == 1 and gcd(x*x, m) == 4
    return m, x, A, B, s


def criterion(R, h, e, P, lam, Ws):
    """best intersection over (kappa, k0, a, c, move); returns (length, choice) of the best"""
    m, x, A, B, s = residues(R, h, e, P)
    w0 = (h*(h*P + 2*e)) % R
    assert s == 4*(w0*P + 1)
    m4R = 4*R
    off = (lam*(B - s) - (1 if lam < 0 else 0)) % m4R
    cut0 = Fr(w0, R) if lam < 0 else 1 - Fr(w0, R)
    s4inv = pow((s//4) % R, -1, R) if R > 1 else 0
    best = (Fr(-1), None)
    for kap in (Fr(0), Fr(lam, 16)):
        f = Fr(h*h*(h*P + 3*e), 2*R*R) + 8*e*kap
        phi = f - (f.numerator // f.denominator)
        fl = f.numerator // f.denominator
        for k0 in range(2*R):
            u0 = (4*e*k0*(k0-1) + 2*A*k0 + fl) % m4R
            for a in (0, 1):
                for c in (0, 1):
                    t = (u0 + c - a - off) % m4R
                    if t % 4: continue
                    p0 = (t//4*s4inv) % R if R > 1 else 0
                    st = (Fr(w0, R)*(p0 - lam) + lam*Fr(h, 2*R)**2) % 1
                    for W in Ws:
                        for move in (0, 1):
                            lo = max(Fr(0), st - move, cut0 if a else Fr(0), 1 - phi if c else Fr(0))
                            hi = min(Fr(1), st - move + W, Fr(1) if a else cut0, Fr(1) if c else 1 - phi)
                            if hi - lo > best[0]:
                                best = (hi - lo, (kap, k0, a, c, move, W, lo, hi))
    return best


def certificate(R, h, e, P, lam):
    """explicit collision at the real modulus m = 4RP for end lam: returns (k, p, value) or None"""
    m, x, A, B, s = residues(R, h, e, P)
    D = Digit(m, x)
    E = D.E
    H = 2*R*R
    N = isqrt(m)
    J = N//H
    M = m//4
    s4inv = pow(s//4, -1, M)
    tried = 0
    for kap in (Fr(0), Fr(lam, 16)):
        base = kap*m
        for k0 in range(2*R):
            # start: k = k0 mod H, 2H <= lam (k - kappa m) < 3H
            if lam == 1:
                lo_k = base + 2*H
                k = -((-lo_k).numerator // (-lo_k).denominator) if lo_k.denominator > 1 else int(lo_k)
                k = int(k)
                k += (k0 - k) % H
            else:
                hi_k = base - 2*H
                k = hi_k.numerator // hi_k.denominator
                k -= (k - k0) % H
            assert 2*H <= lam*(k - base) < 3*H and (k - k0) % H == 0
            F0 = D.Fmod(k)
            d0 = (D.Fmod(k + lam*H) - F0) % m
            if d0 > Fr(m, 2): d0 -= m
            # lift L(i) = F0 + i d0 + 4 e H^2 i (i-1)  (second difference of F along the step is X H^2 = 8 e H^2 mod m)
            L = lambda i: F0 + i*d0 + 4*e*H*H*i*(i-1)
            assert (d0 > 0) == (e > 0) and (d0 + 8*e*H*H*(J-1) > 0) == (e > 0)
            assert abs(d0 + 8*e*H*H*(J-1)) < Fr(m, 2)
            t0 = int(F0) % (4*R)
            phi = F0 - int(F0)
            for a in (0, 1):
                for c in (0, 1):
                    r = (t0 + c - a) % (4*R)
                    # square values at end lam with residue r mod 4R: the address progression of class p0
                    offr = (lam*(B - s) - (1 if lam < 0 else 0))
                    if (r - offr) % 4: continue
                    p0 = (((r - offr) % (4*R))//4*pow((s//4) % R, -1, R)) % R if R > 1 else 0
                    p1 = 2 + (p0 - 2) % R
                    p2 = (E - 3) - ((E - 3 - p0) % R)
                    N1 = (offr + p1*s) % m
                    span = 4*(p2 - p1)
                    pieces = []
                    lo, hi = Fr(N1, m), Fr(N1 + span, m)
                    if hi <= 1: pieces.append((lo, hi))
                    else: pieces += [(lo, Fr(1)), (Fr(0), hi - 1)]
                    cut = Fr(m - s, m) if lam == 1 else Fr(s, m)
                    for (pl, ph) in pieces:
                        l_ = max(pl, cut if a else Fr(0), 1 - phi if c else Fr(0))
                        h_ = min(ph, Fr(1) if a else cut, Fr(1) if c else 1 - phi)
                        if h_ - l_ <= Fr(40, N): continue
                        target = (l_ + h_)/2
                        tried += 1
                        # find i with L(i)/m nearest target mod 1 (monotone lift, span > m)
                        L0 = L(0)
                        if e > 0:
                            goal = (target + ((L0/m - target).__ceil__()))*m
                            lo_i, hi_i = 0, J
                            assert L(hi_i) >= goal
                            while hi_i - lo_i > 1:
                                mid = (lo_i + hi_i)//2
                                if L(mid) >= goal: hi_i = mid
                                else: lo_i = mid
                        else:
                            goal = (target + ((L0/m - target).__floor__()))*m
                            lo_i, hi_i = 0, J
                            assert L(hi_i) <= goal
                            while hi_i - lo_i > 1:
                                mid = (lo_i + hi_i)//2
                                if L(mid) <= goal: hi_i = mid
                                else: lo_i = mid
                        for i in (lo_i, hi_i):
                            kk = k + lam*i*H
                            if not D.in_cube_window(lam, kk): continue
                            Fk = D.Fmod(kk)
                            assert (Fk - L(i)) % m == 0       # the lift is exact
                            v = D.cube(kk)
                            ps = D.find_square(lam, v)
                            if ps:
                                return (kk, ps[0], v, tried, kap, k0, a, c)
    return None


if __name__ == '__main__':
    R = int(sys.argv[1])
    mexps = [int(t) for t in sys.argv[2:]] or [16]
    n = 0; worst = (Fr(10), None); ext = 0; fails = []
    Ws = (Fr(1, 4),) if R == 7 else (Fr(1, 4), Fr(1, 4) + Fr(1, 100))
    for h, e, P0 in cases(R):
        period = 8*R**3
        for lam in (-1, 1):
            n += 1
            # part 1 at the small representative and at a large one (residues must agree)
            Pbig = P0 + period*(10**16//(4*R*period) + 1)
            Pbig2 = P0 + period*(10**23//(4*R*period) + 7)
            b1 = criterion(R, h, e, Pbig, lam, (Fr(1, 4),))
            b2 = criterion(R, h, e, Pbig, lam, Ws)
            b3 = criterion(R, h, e, Pbig2, lam, Ws)
            assert b2[0] == b3[0], (h, e, P0, lam)
            ok = b2[0] >= Fr(1, 100)
            if b1[0] < Fr(1, 100): ext += 1
            if not ok: fails.append(('crit', h, e, P0, lam, float(b2[0])))
            if b2[0] < worst[0]: worst = (b2[0], (h, e, P0, lam, b2[1][:6]))
            # part 2: certificates at real m
            for mx in mexps:
                P = P0 + period*(10**mx//(4*R*period) + 1)
                cert = certificate(R, h, e, P, lam)
                if cert is None: fails.append(('cert', mx, h, e, P0, lam))
    print(f'R={R}: cases {n}; criterion needing the 1/4+1/100 arc: {ext}; '
          f'least best-intersection {float(worst[0]):.6f} at {worst[1]}; failures {len(fails)}')
    for f in fails[:20]: print('  FAIL', f)
