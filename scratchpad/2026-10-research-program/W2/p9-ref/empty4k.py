#!/usr/bin/env python3
"""Referee check: I_b = {n : len_b(n^2) + len_b(n^3) = b} is empty for b = 2^k, k = 4, 8, 12 (and nonempty for k = 6, 10, 14
as a control). Exact: on n in [b^(l-1), b^l) the sum is a step function with breakpoints at ceil(b^(q/2)), ceil(b^(q/3));
all its values are listed for every l with 5l - 3 <= b <= 5l. k = 4 also by brute force over all n < b^5."""
import sys


def iroot_ceil(x, e):
    lo, hi = 0, 1
    while hi ** e < x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e >= x:
            hi = mid
        else:
            lo = mid
    return hi


def nlen(x, b):
    k = b.bit_length() - 1  # b = 2^k: base-b length from the bit length
    return (x.bit_length() + k - 1) // k


def sums_for_length(b, l):
    lo, hi = b ** (l - 1), b ** l
    bps = {lo}
    for q in range(2 * l - 2, 2 * l + 1):
        t = iroot_ceil(b ** q, 2)
        if lo < t < hi:
            bps.add(t)
    for q in range(3 * l - 3, 3 * l + 1):
        t = iroot_ceil(b ** q, 3)
        if lo < t < hi:
            bps.add(t)
    vals = set()
    for n in sorted(bps):
        vals.add(nlen(n * n, b) + nlen(n ** 3, b))
    return vals


for k in (4, 6, 8, 10, 12):
    b = 1 << k
    ls = list(range(max(1, b // 5 - 1), b // 5 + 3))  # every length l with 5l - 3 <= b <= 5l lies here
    allv = set()
    for l in ls:
        allv |= sums_for_length(b, l)
    print(f"k={k} b={b} b mod 5={b % 5} candidate lengths {ls}: attained sums {sorted(allv)}; b attained: {b in allv}")

b = 16
hits = [n for n in range(1, b ** 5) if ((n * n).bit_length() + 3) // 4 + ((n ** 3).bit_length() + 3) // 4 == b]
print(f"k=4 brute force over 1 <= n < 16^5: {len(hits)} n with len(n^2)+len(n^3) = 16")
