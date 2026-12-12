"""T6: g = 9, tau = +-27 family (9 | m, x = 3r, x^3 = p m + 27t, gcd(x^2, m) = 9): true J (low) and K (high) per digit;
for runs >= 0.075 m report m's factorisation class: v3(m), h = gcd(p, 27, m), and the odd-non-3 part of m/9 (prime / other),
and whether x = m - 3 or 3."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from math import gcd
from collections import Counter
def spf(n):
    d = 2
    while d*d <= n:
        if n % d == 0: return d
        d += 1
    return n
def v(n, p):
    e = 0
    while n % p == 0: n //= p; e += 1
    return e
lo, hi = int(sys.argv[1]), int(sys.argv[2])
C = Counter(); mx = Counter(); tot = 0
for b in range(lo, hi+1):
    m = b-1
    if m % 9 or b % 5 == 1: continue
    L = -(-b//5)
    for x in range(3, m, 3):
        X = pow(x, 3, m)
        if X not in (27, m-27) or gcd(x*x, m) != 9: continue
        t = 1 if X == 27 else -1; p = (x**3 - 27*t)//m; h = gcd(gcd(p, 27), m)
        rest = m
        while rest % 2 == 0: rest //= 2
        while rest % 3 == 0: rest //= 3
        cls = 'one' if rest == 1 else ('prime' if spf(rest) == rest else 'composite(spf=%d)' % spf(rest) if spf(rest) < 50 else 'composite(large)')
        for end, val in (('low', J(b, x, L)), ('high', K(b, x, L))):
            tot += 1
            key = (v(m, 3), h, v(m, 2), cls.split('(')[0] if 'composite' in cls and 'large' not in cls else cls, 'm-3' if x == m-3 else ('3' if x == 3 else 'other'))
            mx[key] = max(mx[key], round(val/m, 4))
            if val >= 0.075*m: C[key] += 1
print("ends", tot)
print("runs >= 0.075m by (v3(m), h, v2(m), class of m/(2^a 3^b), digit):")
for k, n in sorted(C.items(), key=lambda z: -z[1]): print("  ", k, n, "max run/m", mx[k])
print("max run/m for classes with no run >= 0.075m:")
for k in sorted(mx):
    if k not in C and mx[k] > 0.04: print("  ", k, mx[k])
