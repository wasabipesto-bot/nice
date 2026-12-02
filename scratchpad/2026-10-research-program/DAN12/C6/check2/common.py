"""Shared helpers for the independent check (check2). Written from PROOF.md only."""
from fractions import Fraction
from math import gcd, log, comb
import random


def digit(m, i, b):
    return (m // b**i) % b


def den(q):
    return Fraction(q).denominator


def gcd_binf(F, b):
    """gcd(F, b^inf) for F != 0: product over p | b of p^{v_p(F)}."""
    assert F != 0
    F = abs(F)
    g = 1
    for p in prime_factors(b):
        while F % p == 0:
            F //= p
            g *= p
    return g


def prime_factors(b):
    ps, m, p = [], b, 2
    while p * p <= m:
        if m % p == 0:
            ps.append(p)
            while m % p == 0:
                m //= p
        p += 1
    if m > 1:
        ps.append(m)
    return ps


def greedy_a(b, s, rng=None, first=False):
    """An element of the set T of Def. 2.3, built digit by digit (Lemma 2.4).
    Returns (a, list of admissible-counts per step)."""
    a = b - 1
    counts = []
    for k in range(1, s):
        U = {digit(a * a, i, b) for i in range(k)} | {digit(a**3, i, b) for i in range(k)}
        assert len(U) == 2 * k
        good = []
        for d in range(b):
            m = a + d * b**k
            d2, d3 = digit(m * m, k, b), digit(m**3, k, b)
            if d2 != d3 and d2 not in U and d3 not in U:
                good.append(d)
        counts.append(len(good))
        if not good:
            return None, counts
        d = good[0] if (first or rng is None) else rng.choice(good)
        a = a + d * b**k
    return a, counts


def in_T(a, b, s):
    if a % b != b - 1:
        return False
    ds = [digit(a * a, i, b) for i in range(s)] + [digit(a**3, i, b) for i in range(s)]
    return len(set(ds)) == 2 * s
