#!/usr/bin/env python3
"""Exact range of roots n with len(n) + len(n^2) = b (base-b digits), the admissible residues of n mod b-1
(brute force on n + n^2 = b(b-1)/2 mod b-1) and the exact candidate count. Python integers only.
usage: bounds.py B [B ...]"""
import sys
from math import isqrt


def ndig(x, b):
    k = 0
    while x:
        x //= b
        k += 1
    return k


def splits(b):
    """Every (len n, len n^2) split that some n realises, with the exact first and last n of each."""
    out = []
    for k in range(1, b):
        lo, hi = b ** (k - 1), b ** k - 1                 # n has k digits
        want = b - k                                      # n^2 must have b-k digits
        a = max(lo, isqrt(b ** (want - 1) - 1) + 1)       # smallest n with n^2 >= b^(want-1)
        z = min(hi, isqrt(b ** want - 1))                 # largest n with n^2 < b^want
        if a <= z:
            assert ndig(a, b) == k and ndig(a * a, b) == want and ndig(z, b) == k and ndig(z * z, b) == want
            # the neighbours fall outside
            assert ndig(a - 1, b) + ndig((a - 1) ** 2, b) != b and ndig(z + 1, b) + ndig((z + 1) ** 2, b) != b
            out.append((k, want, a, z))
    return out


def bounds(b):
    s = splits(b)
    assert len(s) == 1, f"base {b}: {len(s)} length splits"
    return s[0]


def classes(b):
    h = b - 1
    t = (b * (b - 1) // 2) % h
    return [r for r in range(h) if (r + r * r) % h == t]


def count(b):
    _, _, lo, hi = bounds(b)
    tot = 0
    for r in classes(b):
        first = lo + ((r - lo) % (b - 1))
        if first <= hi:
            tot += (hi - first) // (b - 1) + 1
    return tot


if __name__ == "__main__":
    for b in map(int, sys.argv[1:]):
        k, w, lo, hi = bounds(b)
        print(f"b={b} nlo={lo} nhi={hi} lenn={k} lensq={w} splits={len(splits(b))} classes={classes(b)} N={count(b)}")
