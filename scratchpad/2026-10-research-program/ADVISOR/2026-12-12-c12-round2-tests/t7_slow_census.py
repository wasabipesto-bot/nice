"""T7: census of TRUE long ends (J or K >= 0.075 m, cube-cube collisions included) by (g = gcd(x^2, m), tau = x^3 mods m
when |tau| <= 64, else 'big'), all digits x, bases lo..hi (step st).  Shows which slow families actually reach long runs."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from math import gcd
from collections import Counter
lo, hi, st = map(int, sys.argv[1:4])
C = Counter(); mx = {}
for b in range(lo, hi+1, st):
    m = b-1
    if b % 5 == 1: continue
    L = -(-b//5)
    for x in range(1, m):
        Jx = J(b, x, L); Kx = K(b, x, L)
        if max(Jx, Kx) < 0.075*m: continue
        X = pow(x, 3, m); tau = X - m if X > m//2 else X
        key = (gcd(x*x, m), tau if abs(tau) <= 64 else 'big', 'm-2' if x == m-2 else ('m-3' if x == m-3 else ''))
        for end, val in (('J', Jx), ('K', Kx)):
            if val >= 0.075*m: C[(key, end)] += 1; mx[(key, end)] = max(mx.get((key, end), 0), round(val/m, 4))
for k, n in sorted(C.items(), key=lambda z: -z[1]): print(k, n, "max/m", mx[k])
