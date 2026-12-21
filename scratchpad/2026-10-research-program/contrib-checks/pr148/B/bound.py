#!/usr/bin/env python3
"""PR 148 referee B: exact check, per base, of the inequalities of my own proof (CHECK-B.md section 2), and of
the contributor's size lemma 4*max(I_b) < b^L, for 2 <= b <= BMAX with 5 ∤ b and I_b nonempty.

My proof needs, with xmin = 2*min(I_b)+1, xmax = 2*max(I_b)-1, c = L-2, c' = 2L-3, eta = 2/b:
  (P1) xmin > 2 b^c                       (top signed digit of A = n^2-n'^2 above the cutoff)
  (P2) 3 xmin^2 > 8 b^c'                  (B >= 3x^2/4 > 2 b^c')
  (P3) 4 (b+2) b^(L-1) < 3 (b-2) xmin     (excludes u <= L-1)
  (P4) b^L (b-2) >= (b+2) xmax            (excludes u >= L)
All in integers.
"""
import sys


def ln(b, y):
    k = 0
    while y:
        y //= b
        k += 1
    return k


def f(b, n):
    return ln(b, n * n) + ln(b, n ** 3)


def first_ge(b, target, hi):
    lo = 1
    while lo < hi:
        mid = (lo + hi) // 2
        if f(b, mid) >= target:
            hi = mid
        else:
            lo = mid + 1
    return lo


bmax = int(sys.argv[1])
proof_ok, proof_fail, size_fail = [], [], []
for b in range(3, bmax + 1):
    if b % 5 == 0:
        continue
    L = (b + 3) // 5
    a = first_ge(b, b, b ** (L + 1))
    z = first_ge(b, b + 1, b ** (L + 1))
    if z <= a:
        continue
    xmin, xmax = 2 * a + 1, 2 * (z - 1) - 1
    c, c3 = max(L - 2, 0), max(2 * L - 3, 0)
    P1 = xmin > 2 * b ** c
    P2 = 3 * xmin * xmin > 8 * b ** c3
    P3 = 4 * (b + 2) * b ** (L - 1) < 3 * (b - 2) * xmin
    P4 = b ** L * (b - 2) >= (b + 2) * xmax
    (proof_ok if (P1 and P2 and P3 and P4) else proof_fail).append((b, P1, P2, P3, P4))
    if not 4 * (z - 1) < b ** L:
        size_fail.append(b)
print("bases (5∤b, I_b nonempty) where all four inequalities hold:", [t[0] for t in proof_ok])
print("bases where some fail (b, P1, P2, P3, P4):", proof_fail)
print("bases (5∤b, I_b nonempty) where the size lemma 4*max(I_b) < b^L FAILS:", size_fail)
