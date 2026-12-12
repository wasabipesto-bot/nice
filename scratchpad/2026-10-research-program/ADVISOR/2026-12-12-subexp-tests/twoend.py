"""Exact two-end survivor counts at small bases.
For each candidate n and a shape (s low digits, t high digits of n): the certified digits are the s lowest
digits of n^2 and n^3 and the leading digits of n^2, n^3 constant over the prefix interval of n.
Counts the n whose certified digits are pairwise distinct (Z in candidate units).
usage: python3 -I twoend.py b s t"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng, ndig, digits


def lead_cert(lo, hi, b, e):
    """leading digits of x^e constant for all x in [lo, hi] (equal length assumed), big-endian list."""
    a, z = lo ** e, hi ** e
    if ndig(a, b) != ndig(z, b):
        return []
    da, dz = digits(a, b)[::-1], digits(z, b)[::-1]
    out = []
    for x, y in zip(da, dz):
        if x != y:
            break
        out.append(x)
    return out


def certified(n, b, L, s, t, lo, hi):
    w = b ** s
    low = [(n * n) % (b ** s), (n ** 3) % (b ** s)]
    c = []
    for v in low:
        c += [(v // b ** i) % b for i in range(s)]
    W = b ** (L - t)
    plo, phi = max(lo, (n // W) * W), min(hi, (n // W) * W + W - 1)
    c += lead_cert(plo, phi, b, 2) + lead_cert(plo, phi, b, 3)
    return c


if __name__ == "__main__":
    b, s, t = map(int, sys.argv[1:4])
    lo, hi = rng(b)
    L = ndig(hi, b)
    tot = ok = 0
    for n in range(lo, hi + 1):
        tot += 1
        c = certified(n, b, L, s, t, lo, hi)
        if len(set(c)) == len(c):
            ok += 1
    print(b, s, t, tot, ok)
