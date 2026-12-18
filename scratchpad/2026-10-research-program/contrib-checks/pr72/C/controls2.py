#!/usr/bin/env python3
"""Referee C, PR 72: (4;2;16) digits with R in {1,7}: #64 section 4 predicts a square-cube match with the cube
position near lambda*k = kappa*m, kappa in {0, 1/16}; controls.py scanned kappa = 0 only.  Here: scan near m/16."""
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
for m in (7*2**44, 307079167868928):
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
