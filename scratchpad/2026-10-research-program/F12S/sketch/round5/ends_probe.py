#!/usr/bin/env python3
"""Round 5 probe (run on eventeo): exact ends J(x), K(x) of the package's definitions (F12S/Defs.lean: LowOK,
HighOK, JGe, KGe, Long) by digit-by-digit expansion, for the digits named on the command line or for all digits.
usage: ends_probe.py m all            every digit with a long end (>= ceil(m/10)), with gcd(m,x^2)
       ends_probe.py m x1 x2 ...      J and K of the given digits (negative x means m + x; 'h+3' style not parsed)
"""
import sys
from math import gcd

def ends(m, x):
    b = m + 1
    Lw = (b + 4) // 5
    cap = Lw - 1
    # low end: digits of y = x^2/m^2 and z = -x^3/m^3 in Z_b (b-adic), m a unit mod b (m = -1 mod b)
    inv2 = pow(m * m, -1, b); inv3 = pow(m ** 3, -1, b)
    ry, rz = x * x, -(x ** 3)
    seen = set(); J = 0
    for v in range(1, cap + 1):
        dy = (ry * inv2) % b; ry = (ry - dy * m * m) // b
        dz = (rz * inv3) % b; rz = (rz - dz * m ** 3) // b
        if dy == dz or dy in seen or dz in seen: break
        seen.add(dy); seen.add(dz); J = v
    # high end: HighOK b x u: square digits j in [l2+1, u-2), cube digits j in [l3+1, u-3) all distinct
    q2, q3 = m * m, m ** 3
    p2, p3 = x * x, x ** 3
    l2 = 0 if q2 <= b * p2 else (1 if q2 <= b * b * p2 else 2)
    l3 = 0 if q3 <= b * p3 else (1 if q3 <= b * b * p3 else 2)
    sq = {}; cu = {}
    r2, r3 = p2 % q2, p3 % q3
    if p2 == q2: r2 = 0
    K = 7
    seenH = set(); ok = True
    # digits j = 1, 2, ...: fracDig b p q j = floor(b^j p / q) mod b
    d2 = []; d3 = []
    R2, R3 = p2, p3
    for j in range(1, cap + 1):
        R2 *= b; d2.append((R2 // q2) % b); R2 %= q2
        R3 *= b; d3.append((R3 // q3) % b); R3 %= q3
    for u in range(1, cap + 1):
        # the lists for u: squares j in [l2+1, u-2), cubes j in [l3+1, u-3); going from u-1 to u adds square
        # digit j = u-3 (if >= l2+1) and cube digit j = u-4 (if >= l3+1)
        js = u - 3; jc = u - 4
        if js >= l2 + 1:
            d = d2[js - 1]
            if d in seenH: ok = False
            seenH.add(d)
        if ok and jc >= l3 + 1:
            d = d3[jc - 1]
            if d in seenH: ok = False
            seenH.add(d)
        if not ok: break
        K = max(K, u)
    return J, K

def main():
    m = int(sys.argv[1])
    bar = (m + 9) // 10
    if sys.argv[2] == 'all':
        out = []
        for x in range(1, m):
            J, K = ends(m, x)
            if max(J, K) >= bar: out.append((x, J, K, gcd(m, x * x)))
        print('m =', m, 'bar =', bar, 'digits with a long end:', len(out))
        for x, J, K, g in out: print('   x =', x, '(m - x =', m - x, ') J =', J, 'K =', K, 'g =', g)
    else:
        for s in sys.argv[2:]:
            x = int(s)
            if x < 0: x += m
            J, K = ends(m, x)
            print('m =', m, 'bar =', bar, 'x =', x, 'J =', J, 'K =', K, 'g =', gcd(m, x * x))

main()
