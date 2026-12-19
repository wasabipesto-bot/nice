#!/usr/bin/env python3
"""Referee A, PR 106: recheck sampled witnesses ('W G P x tau end p k att' lines) in Python big integers,
by a second route: the b-adic digit forms of [N] (digit j >= 0 of -R/Q is floor(b*{b^(-j-1) R/Q}),
digit j >= 1 after the point of R/Q is floor(b*{b^(j-1) R/Q})), not the progressions of the C++ program.
Low square: digit p >= 2 of x^2/m^2 = digit p of -rho, rho = (m^2 - x^2)/m^2 (XII5 Lemma 1(a), carry only at 0, 1).
"""
import sys
from math import gcd

FAM = {3: (3, 1, 18), 4: (4, 1, 24), 8: (4, 1, 24), 9: (9, 4, 27)}
n = 0
for line in sys.stdin:
    if not line.startswith("W "):
        continue
    _, G, P, x, tau, end, p, k, att = line.split()
    G, P, x, tau, end, p, k = map(int, (G, P, x, tau, end, p, k))
    m = G * P; b = m + 1; m2 = m * m; m3 = m2 * m
    g, Q, T = FAM[G]
    # family membership, from the definitions
    assert all(P % d for d in range(2, int(P ** 0.5) + 1)), "P not prime"
    assert 16_000_000 < m < 10 ** 9 and 0 < x < m and abs(tau) == T
    assert gcd(x * x, m) == g and (Q * x ** 3 - tau) % (g * m) == 0
    E = -(-m // 10)
    assert 2 <= p <= E - 3
    X = x ** 3
    if end == 1:
        assert 2 <= k <= E - 5
        j = k + 1                      # cube digit j after the point, j >= 3
        sq = b * (pow(b, p - 1, m2) * x * x % m2) // m2
        cu = b * (pow(b, j - 1, m3) * X % m3) // m3
    else:
        assert -E <= k <= -1
        j = -k - 1                     # cube digit j of -X/m^3, 0 <= j <= E-1
        sq = b * (pow(b, -p - 1, m2) * (m2 - x * x) % m2) // m2
        cu = b * (pow(b, -j - 1, m3) * X % m3) // m3
    assert sq == cu, line
    n += 1
print("sampled witnesses rechecked by the [N] digit forms:", n)
