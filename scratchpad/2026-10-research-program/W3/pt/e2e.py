#!/usr/bin/env python3
"""e2e.py out_<b>.txt ... : end-to-end test of the accounting (4.1) of W3/P1T-MIDDLE.md on exact tallies.

For b = 2q and every 6 <= k <= K, with the true orders d = ord_q(3 sigma):
  per even residue:  N_k(r0) <= P_k [1 + exc_k(r0) - (1/2)(1 - s_k(r0))]
  per unit residue:  N_k(r0) <= P_k (1 - [floor(r0^2/b) odd]/(q-1))
  total:             T_k     <= P_k [T_1 - n1/(q-1) + Excess_k - Savings_k]
An independent re-implementation of the formulas (not importing thm1.py).
"""
import sys
from math import lgamma, exp
from collections import defaultdict


def order(x, q):
    x %= q
    k, y = 1, x
    while y != 1:
        y = y * x % q
        k += 1
    return k


def main(path):
    b = int(path.split('_')[-1].split('.')[0])
    q = b // 2
    N = defaultdict(int)
    for line in open(path):
        w = line.split()
        if w[0] == 'T':
            i, r0, m, n, s = map(int, w[1:])
            N[(i, r0)] += n
    K = max(i for i, _ in N)
    G = lambda f: exp(lgamma(f / 2 + 1) - lgamma(f / 2 + 0.5))
    rho = lambda i: G(q) / G(q - i)
    P = {1: 1}
    for i in range(2, K + 1):
        P[i] = P[i - 1] * (b - 2 * (i - 1))
    res = sorted(r0 for (i, r0) in N if i == 1)
    bad = 0
    tests = 0
    for k in range(6, min(K, q) + 1):
        M = (k - 3) // 2
        tot_bound = 0.0
        tot = 0
        for r0 in res:
            tot += N[(k, r0)]
            if r0 % 2:
                bnd = 1.0 - (1.0 / (q - 1) if (r0 * r0 // b) % 2 else 0.0)
            else:
                d = order(3 * (r0 // 2), q)
                exc = 0.0
                for m in range(1, M + 1):
                    if not (d >= 2 and d >= 4 * m + 4):
                        exc += 2.0 ** (-m) * (rho(2 * m + 3) - 1)
                if not (d >= 2 and d >= 2 * k - 2):
                    exc += 2.0 ** (-M) * (rho(k) - 1)
                s = 1.0
                if d >= 2:
                    for j in range(5, k):
                        if (2 * j) % d and (2 * j - 2) % d:
                            s *= 1 - 1 / (b - 2 * j)
                bnd = 1 + exc - 0.5 * (1 - s)
            tests += 1
            if N[(k, r0)] > P[k] * bnd * (1 + 1e-9):
                bad += 1
                print(f"  FAIL b={b} k={k} r0={r0}: N={N[(k, r0)]} bound={P[k] * bnd:.1f}")
            tot_bound += bnd
        print(f"b={b} k={k}: T_k={tot}  P_k*bracket={P[k] * tot_bound:.1f}  T_1*P_k={len(res) * P[k]}  "
              f"bracket-T_1={tot_bound - len(res):+.4f}  T_k/(P_k*bracket)={tot / (P[k] * tot_bound):.5f}")
    print(f"b={b}: per-residue cells tested {tests}, failures {bad}")


for p in sys.argv[1:]:
    main(p)
