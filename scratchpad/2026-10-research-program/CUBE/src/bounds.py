#!/usr/bin/env python3
"""Exact first and last n whose cube has exactly b base-b digits; candidate count; the conjecture's E3(b)."""
import sys
from fractions import Fraction
from math import factorial

def icbrt(x):
    lo, hi = 0, 1
    while hi ** 3 <= x:
        hi *= 2
    while lo < hi - 1:
        mid = (lo + hi) // 2
        if mid ** 3 <= x:
            lo = mid
        else:
            hi = mid
    return lo

def bounds(b):
    lo = icbrt(b ** (b - 1) - 1) + 1          # smallest n with n^3 >= b^(b-1)
    hi = icbrt(b ** b - 1)                    # largest n with n^3 < b^b
    return lo, hi

def classes(b):
    t = (b * (b - 1) // 2) % (b - 1)
    return [x for x in range(b - 1) if pow(x, 3, b - 1) == t]

def count(b):
    lo, hi = bounds(b)
    tot = 0
    for r in classes(b):
        first = lo + ((r - lo) % (b - 1))
        if first <= hi:
            tot += (hi - first) // (b - 1) + 1
    return tot

def beta(b):
    m = b ** 3
    good = 0
    for t in range(m):
        c = pow(t, 3, m)
        d = (c % b, (c // b) % b, c // (b * b))
        good += len(set(d)) == 3
    return Fraction(good, m) / (Fraction(b - 1, b) * Fraction(b - 2, b))

if __name__ == "__main__":
    for b in map(int, sys.argv[1:]):
        lo, hi = bounds(b)
        N = count(b)
        be = beta(b)
        E = N * (b - 1) * Fraction(factorial(b), b ** b) * be
        print(f"b={b} nlo={lo} nhi={hi} classes={classes(b)} N={N} beta={float(be):.5f} E3={float(E):.2f}")
