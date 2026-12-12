"""T6 (turn-2 eq. 2): for m = 4M, x = 2r, x^3 = P m + 8t with 4 | P (p = P/4), t in {+-1, +-2}:
cube digit C_x(k) == 4 q(k) + floor(W(k) + Y(k)) (mod m), q(k) = t k^2 + (p - t) k, W(k) = p/M + t/(2M^2) + 2tk/M,
Y(k) = {(4q(k) + W(k)) / (4M)}; k = j - 1 for high cube digit j (of (x/m)^3), k = -j-1 for low cube digit j (of n^3).
Checks against the exact digit formulas (lib.high_cu, lib.low_cu) for every such x in the given bases."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import floor
from lib import high_cu, low_cu
lo, hi = int(sys.argv[1]), int(sys.argv[2]); nd = int(sys.argv[3])
tested = bad = digits = 0
for b in range(lo, hi+1):
    m = b-1
    if m % 4: continue
    M = m//4
    for x in range(2, m, 2):
        X = x**3; P = (X + m//2)//m; tau = X - P*m
        if tau % 8 or abs(tau//8) not in (1, 2) or P % 4: continue
        t = tau//8; p = P//4; tested += 1
        def pred(k):
            q = t*k*k + (p-t)*k
            W = F(p, M) + F(t, 2*M*M) + F(2*t*k, M)
            Y = ((4*q + W)/(4*M)) % 1
            return (4*q + floor(W + Y)) % m
        for j in range(1, nd):
            for k, true in ((j-1, high_cu(b, x, j)), (-j-1, low_cu(b, x, j))):
                digits += 1
                if pred(k) != true % m:
                    bad += 1
                    if bad <= 5: print("MISMATCH", b, x, t, p, j, k, pred(k), true)
print("bases", lo, hi, "digits x tested", tested, "digit comparisons", digits, "mismatches", bad)
