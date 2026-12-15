#!/usr/bin/env python3
"""Referee A, PR 36: exact ends J(x), K(x) from the [C12] definitions (XII-14 §1), written from scratch.

Low end J(x): largest v <= L-1 such that the low v b-adic digits of x^2/m^2 and of -x^3/m^3 are 2v distinct values.
  b-adic digits of A/m^k (gcd(m,b)=1, m = -1 mod b): d = A*(-1)^k mod b, A <- (A - d*m^k)/b (exact).
High end K(x): largest u <= L-1 such that digits z2+1..u-3 after the point of (x/m)^2 and z3+1..u-4 of (x/m)^3 are
  distinct (union), K >= 7 by convention. Digit j>=1 of A/M: floor(R_j/M) with R_j = b^j A mod (bM).
A cap stops the scan: the result is reported as '>= cap'.
Usage: python3 -I ends36.py P x end(J|K) cap
"""
import sys


def low_end(x, m, L, cap):
    b = m + 1
    seen = bytearray(b // 8 + 1)
    A2, M2 = x * x, m * m
    A3, M3 = -x ** 3, m ** 3
    v = 0
    lim = min(L - 1, cap)
    while v < lim:
        d2 = A2 % b
        A2 = (A2 - d2 * M2) // b
        d3 = (-A3) % b
        A3 = (A3 - d3 * M3) // b
        # note: -x^3/m^3 = A3/m^3 with A3 = -x^3; m^3 = -1 mod b so d = A3 * (-1) mod b, A3 <- (A3 - d*m^3)/b
        if d2 == d3:
            return v, False
        if (seen[d2 >> 3] >> (d2 & 7)) & 1 or (seen[d3 >> 3] >> (d3 & 7)) & 1:
            return v, False
        seen[d2 >> 3] |= 1 << (d2 & 7)
        seen[d3 >> 3] |= 1 << (d3 & 7)
        v += 1
    return v, v >= cap


def high_end(x, m, L, cap):
    b = m + 1
    M2, M3 = m * m, m ** 3
    bM2, bM3 = b * M2, b * M3
    # leading zeros
    def zeros(A, M, bM):
        R = (b * A) % bM
        z = 0
        while R // M == 0:
            z += 1
            R = (b * R) % bM
        return z
    z2 = zeros(x * x, M2, bM2)
    z3 = zeros(x ** 3, M3, bM3)
    # iterators: R2 holds digit index j2 (next square digit to add), R3 likewise
    R2 = (b * x * x) % bM2
    j2 = 1
    R3 = (b * x ** 3) % bM3
    j3 = 1
    seen = bytearray(b // 8 + 1)
    lim = min(L - 1, cap)

    def advance_to(R, j, target, bM):
        while j < target:
            R = (b * R) % bM
            j += 1
        return R, j
    R2, j2 = advance_to(R2, j2, z2 + 1, bM2)
    R3, j3 = advance_to(R3, j3, z3 + 1, bM3)
    u = 1
    ok = u
    while u < lim:
        u += 1
        # square digits up to u-3, cube up to u-4
        if j2 <= u - 3:
            d = R2 // M2
            if (seen[d >> 3] >> (d & 7)) & 1:
                return max(u - 1, 7), False
            seen[d >> 3] |= 1 << (d & 7)
            R2 = (b * R2) % bM2
            j2 += 1
        if j3 <= u - 4:
            d = R3 // M3
            if (seen[d >> 3] >> (d & 7)) & 1:
                return max(u - 1, 7), False
            seen[d >> 3] |= 1 << (d & 7)
            R3 = (b * R3) % bM3
            j3 += 1
    return max(u, 7), u >= cap


def main():
    P, x, which, cap = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], int(sys.argv[4])
    m = 8 * P
    b = m + 1
    L = -(-b // 5)
    f = low_end if which == 'J' else high_end
    e, capped = f(x, m, L, cap)
    print(f"P={P} m={m} x={x} {which}={'>=' if capped else ''}{e} ({e / P:.6f} P)", flush=True)


if __name__ == '__main__':
    main()
