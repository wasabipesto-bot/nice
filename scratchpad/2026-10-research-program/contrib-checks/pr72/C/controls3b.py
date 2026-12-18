#!/usr/bin/env python3
"""Referee C, PR 72: long scan for the (4;2;16) digit x = m/2 - 2 (R = 1, eps = -1) at m1 = 7*2^44: first
square-cube match with both positions <= m/16 + 100 sqrt(m), cube positions scanned from the start and from m/16,
up to 6e6 positions each (the sweep of #64 section 2 needs up to about sqrt(m/16) steps of H = 2)."""
from math import gcd, isqrt
import sys
m = 307079167868928; b = m + 1; m2 = m*m; m3 = m**3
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
for end in ('low', 'high'):
    for start in (3, m//16 - 3):
        found = None
        f = cu_low if end == 'low' else cu_high
        for j in range(start, start + 6_000_000):
            if j > Ep - 6: break
            p = sq_pos(f(j), end, Ep - 5)
            if p is not None: found = (j, p); break
        print(f"x=m/2-2 end={end} scan from {start}: first match {found}", flush=True)
