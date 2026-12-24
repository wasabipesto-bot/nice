#!/usr/bin/env python3
"""cert_check.py file ... -- evaluates the certificate of Theorem 3 (W3/P1T-SMALL-PRIMES.md, section 2) from the
lines printed by cert.py ("b=.. T: T1 T2 T3 T4  U_4=..  X_4: x1 x2 x3 x4"), independently of hybrid.py
(tabulated value function, no shared code).  J = 4 throughout.  Exact integers and Fractions only.

  D[n][f0][f1]: D[0] = 1;  D[n][f0][f1] = max(2 f0 D[n-1][f0-2][f1] if f0 >= 2, 2 f1 D[n-1][f0][f1-2] if f1 >= 2,
                                             2 min(f0,f1) D[n-1][f0-1][f1-1] if f0, f1 >= 1), else 0
  Dm[n] = max of D[n][q-e][q-(8-e)] over 2 <= e <= 8 with e <= q and 8-e <= q
  B°_k = U_4 Pi(4,k) + sum_{m=1..3} x_m Dm[min(k,2m+3)-4] Pi(2m+3,k)
         + sum_{m=4..k-1} x_4 Dm[min(k,2m+3)-4] Pi(2m+3,k) / 2^(m-3)  +  x_4 Dm[k-4] / 2^(k-4),
  Pi(i,k) = prod_{i <= j < k} (b-2j)  (1 if i >= k).      Checked: T_k <= T_1 P_k (k = 2,3,4), B°_k <= T_1 P_k (5 <= k <= q).
"""
import re
import sys
from fractions import Fraction


def check(b, T, U4, x):
    q = b // 2
    assert T[1] == b - 4 and T[4] == U4 + sum(x[1:])
    N = q - 4
    D = [[[1] * (q + 1) for _ in range(q + 1)]]
    for n in range(1, N + 1):
        prev = D[-1]
        cur = [[0] * (q + 1) for _ in range(q + 1)]
        for f0 in range(q + 1):
            for f1 in range(q + 1):
                v = 0
                if f0 >= 2:
                    v = max(v, 2 * f0 * prev[f0 - 2][f1])
                if f1 >= 2:
                    v = max(v, 2 * f1 * prev[f0][f1 - 2])
                if f0 >= 1 and f1 >= 1:
                    v = max(v, 2 * min(f0, f1) * prev[f0 - 1][f1 - 1])
                cur[f0][f1] = v
        D.append(cur)
    Dm = [max(D[n][q - e][q - (8 - e)] for e in range(2, 9) if e <= q and 8 - e <= q) for n in range(N + 1)]

    def Pi(i, k):
        r = 1
        for j in range(i, k):
            r *= b - 2 * j
        return r

    ok = all(T[k] <= T[1] * Pi(1, k) for k in (2, 3, 4))
    worst = Fraction(0)
    for k in range(5, q + 1):
        B = Fraction(U4 * Pi(4, k))
        for m in (1, 2, 3):
            B += x[m] * Dm[min(k, 2 * m + 3) - 4] * Pi(2 * m + 3, k)
        for m in range(4, k):
            B += Fraction(x[4] * Dm[min(k, 2 * m + 3) - 4] * Pi(2 * m + 3, k), 2 ** (m - 3))
        B += Fraction(x[4] * Dm[k - 4], 2 ** (k - 4))
        bound = T[1] * Pi(1, k)
        ok = ok and B <= bound
        worst = max(worst, B / bound)
    print(f"b={b} q={q}: {'PASS' if ok else 'FAIL'} for every 1 <= k <= {q}; largest B°_k/(T_1 P_k) = {float(worst):.6f}")


for path in sys.argv[1:]:
    for line in open(path):
        mo = re.match(r"b=(\d+) T: (\d+) (\d+) (\d+) (\d+)\s+U_4=(\d+)\s+X_4: (\d+) (\d+) (\d+) (\d+)", line)
        if mo:
            g = [int(v) for v in mo.groups()]
            check(g[0], [0] + g[1:5], g[5], [0] + g[6:10])
