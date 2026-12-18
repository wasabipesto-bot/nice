#!/usr/bin/env python3
"""Referee C (third reading), PR 76 (adapted from our own pr72/C/controls2.py and controls3b.py): (4;2;16) digits with
R in {1,7} at m1 = 7*2^41 and m2 = 9*9919*2^27: #64 section 4 predicts a square-cube match with the cube position near
lambda*k = kappa*m, kappa in {0, 1/16}; controls.py scanned kappa = 0 only. Part 1: scan from m/16 (300,000 positions).
Part 2: for x = m/2 - 2 (R = 1, eps = -1) long scans (up to 6e6 cube positions) from 3 and from m/16 - 3, both ends.
All positions must stay <= m/16 + 100 sqrt(m) (the allowance of #64), which is < ceil(m/10)."""
import sys
from math import gcd, isqrt
sys.path.insert(0, '.')
from controls import Base
def four_digits(m, Rset=(1, 7)):
    M = m//4; res = []
    for R in Rset:
        if M % R: continue
        Pp = M//R
        for h in range(1, 2*R, 2):
            if gcd(h, R) != 1: continue
            for eps in (1, -1):
                y = h*Pp + eps
                if (y*y + eps*y + 1) % R: continue
                x = 2*y
                if not (0 < x < m) or gcd(x*x, m) != 4: continue
                X = x**3
                if (X - 8*eps) % (2*m): continue
                if ((X - 8*eps)//(2*m)) % 2 == 0: continue
                if M//gcd(y - eps, M) != R: continue
                res.append((x, R, eps))
    return res
MS = (7*2**41, 9*9919*2**27)
for m in MS:
    Bs = Base(m); N = isqrt(m); Ep = m//16 + 100*N + 1
    for x, R, eps in four_digits(m):
        X = x**3; x2 = x*x
        for end in ('low', 'high'):
            found = None
            j0 = m//16 - 3 if end == 'low' else m//16 - 1
            for j in range(j0, j0 + 300000):
                if j > Ep - 6: break
                v = Bs.cu_low(X, j) if end == 'low' else Bs.cu_high(X, j)
                p = Bs.sq_find(x2, v, end, 3, Ep - 5)
                if p is not None: found = (j, p, round((j - m//16)/N, 4)); break
            print(f"m={m} x={x} R={R} eps={eps} end={end}: {found}  (cube pos, square pos, (cube pos - m/16)/sqrt m)", flush=True)
# part 2
for m in MS:
    b = m + 1; m2 = m*m; m3 = m**3
    N = isqrt(m); Ep = m//16 + 100*N + 1
    x = m//2 - 2; X = x**3; x2 = x*x
    B, s = divmod(x2, m); g = gcd(s, m); mg = m//g; sinv = pow(s//g, -1, mg)
    assert s == 4 and g == 4
    def cu_low(j):
        inv = 1 - (j+1)*m + ((j+1)*(j+2)//2)*m2
        t = b*((X*inv) % m3); d = t//m3
        return d - 1 if t % m3 == 0 else d
    def cu_high(j):
        r = (X*(1 + (j-1)*m + ((j-1)*(j-2)//2)*m2)) % m3
        return (b*r)//m3
    def sq_pos(v, end, hi):
        best = None
        for Nn in (v, v-1):
            if not (0 <= Nn < m): continue
            if end == 'low':
                if Nn + (1 if Nn >= s else 0) != v: continue
                rhs, off = Nn + B + 1, 1
            else:
                if Nn + (1 if Nn >= m - s else 0) != v: continue
                rhs, off = Nn - B, -1
            if rhs % g: continue
            p = ((rhs//g)*sinv) % mg - off
            while p < 3: p += mg
            if p <= hi and (best is None or p < best): best = p
        return best
    Bs = Base(m)
    for j in (5, 77, 1000):  # spot validation of the inlined digit functions against controls.Base
        assert cu_low(j) == Bs.cu_low(X, j) and cu_high(j) == Bs.cu_high(X, j)
    for end in ('low', 'high'):
        for start in (3, m//16 - 3):
            found = None
            f = cu_low if end == 'low' else cu_high
            for j in range(start, start + 6_000_000):
                if j > Ep - 6: break
                p = sq_pos(f(j), end, Ep - 5)
                if p is not None: found = (j, p); break
            print(f"m={m} x=m/2-2 end={end} scan from {start}: first match {found}; allowance m/16+100N = {Ep-1}", flush=True)
