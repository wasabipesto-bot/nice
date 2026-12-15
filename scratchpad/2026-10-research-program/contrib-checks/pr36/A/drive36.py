#!/usr/bin/env python3
"""Referee A, PR 36: run exact ends (ends36.py functions) for the near-critical classes outside K8 at one prime P.
Usage: python3 -I drive36.py P group cap_fraction_num cap_fraction_den
groups: ex  = exceptional digits 4P-2, 4P+2 (g=4, 2x^3 = +-16 mod 4m)
        g8q1 = 4P-4, 4P+4, 4, m-4 (g=8, x^3 = +-64 mod 8m)
        g8q2 = x = 4u', u' < 2P, 2u'^3 = +-1 mod P (g=8, 2x^3 = +-64 mod 8m)
        g8q4, g8q6 likewise with 4u'^3, 6u'^3
"""
import sys
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ends36 import low_end, high_end  # noqa: E402


def cube_roots(c, P):
    c %= P
    if P % 3 == 2:
        return [pow(c, (2 * P - 1) // 3, P)]
    return [r for r in range(1, P) if (r * r * r - c) % P == 0]  # only for small P


def in_K8(x, m):
    from math import gcd
    if gcd(x * x, m) != 4:
        return False
    t = pow(x, 3, 4 * m)
    return any((t - s) % (4 * m) == 0 for s in (8, -8, 24, -24))


def group(P, g):
    m = 8 * P
    if g == 'ex':
        return [4 * P - 2, 4 * P + 2]
    if g == 'g8q1':
        return [4, 4 * P - 4, 4 * P + 4, m - 4]
    q = int(g[3:])
    out = []
    for sgn in (1, -1):
        for u in cube_roots(sgn * pow(q, P - 2, P), P):
            for up in (u, u + P):
                if 0 < up < 2 * P:
                    out.append(4 * up)
    return sorted(set(out))


def main():
    P, g, num, den = int(sys.argv[1]), sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
    m = 8 * P
    b = m + 1
    L = -(-b // 5)
    cap = -(-num * P // den)
    for x in group(P, g):
        from math import gcd
        info = f"g={gcd(x * x, m)} K8={in_K8(x, m)} x^3 mod 8m={pow(x, 3, 8 * m)} (or -{8 * m - pow(x, 3, 8 * m)})"
        for which, f in (('J', low_end), ('K', high_end)):
            e, capped = f(x, m, L, cap)
            print(f"P={P} x={x} {info} {which}={'>=' if capped else ''}{e} = {e / P:.6f} P (cap {cap})", flush=True)


if __name__ == '__main__':
    main()
