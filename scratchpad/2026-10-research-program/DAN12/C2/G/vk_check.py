#!/usr/bin/env python3
"""Independent check of vk.py: V_k by solving the normal equations of min sum h(x) (1 + a_1 x + ... + a_k x^k)^2
exactly (Fractions, Gaussian elimination), for k = 1..kmax, from the same histogram."""
import sys
from fractions import Fraction
f, kmax = sys.argv[1], int(sys.argv[2])
xs, ws = zip(*[(int(a), int(b)) for a, b in (l.split() for l in open(f))])
N = sum(ws)
mom = [sum(w * x ** j for x, w in zip(xs, ws)) for j in range(2 * kmax + 1)]
out = []
for k in range(1, kmax + 1):
    # minimise N + 2 a.m1 + a^T M a, m1_i = mom[i], M_ij = mom[i+j], i,j = 1..k  ->  M a = -m1
    A = [[Fraction(mom[i + j]) for j in range(1, k + 1)] + [Fraction(-mom[i])] for i in range(1, k + 1)]
    for c in range(k):
        p = next(r for r in range(c, k) if A[r][c] != 0)
        A[c], A[p] = A[p], A[c]
        for r in range(k):
            if r != c and A[r][c] != 0:
                t = A[r][c] / A[c][c]
                A[r] = [u - t * v for u, v in zip(A[r], A[c])]
    a = [A[i][k] / A[i][i] for i in range(k)]
    V = N + sum(a[i] * mom[i + 1] for i in range(k))
    out.append(f"k={k}:{float(V):.4g}")
print(f, "N =", N, " ".join(out))
