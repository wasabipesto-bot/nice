#!/usr/bin/env python3
"""Exact |I_b|, |A_b| and the random-digit main term M(b) = |A_b|*(b-1)*b!/b^b
for the bases 8..140, with the pinned definitions (Basic.lean of the conjectures' statement files):
  I_b = {n < b^rootBound : len_b(n^2) + len_b(n^3) = b},
  A_b = {n in I_b : n^2 + n^3 == b(b-1)/2 (mod b-1)}.
Exact integer arithmetic; only the last column is a float. Assignment R2 of Z12/BRIEF.md.
Usage: python3 -I model_counts.py > model_counts.out
"""
import math
from fractions import Fraction


def iroot(x, k):
    """floor of the k-th root of the integer x >= 0."""
    if x < 2:
        return x
    r = 1 << ((x.bit_length() + k - 1) // k)
    while True:
        s = ((k - 1) * r + x // r ** (k - 1)) // k
        if s >= r:
            break
        r = s
    while r ** k > x:
        r -= 1
    while (r + 1) ** k <= x:
        r += 1
    return r


def len_interval(b, e, s):
    """[lo, hi] of the n >= 1 with len_b(n^e) = s (s >= 1), i.e. b^(s-1) <= n^e < b^s."""
    lo_pow = b ** (s - 1)
    lo = iroot(lo_pow, e)
    if lo ** e < lo_pow:
        lo += 1
    hi = iroot(b ** s - 1, e)
    return max(lo, 1), hi


def intervals_I(b):
    out = []
    for s2 in range(1, b):
        s3 = b - s2
        lo2, hi2 = len_interval(b, 2, s2)
        lo3, hi3 = len_interval(b, 3, s3)
        lo, hi = max(lo2, lo3), min(hi2, hi3)
        if lo <= hi:
            out.append((s2, s3, lo, hi))
    return out


def count_class(lo, hi, r, m):
    """#{n in [lo, hi] : n == r (mod m)}."""
    return (hi - r) // m - (lo - 1 - r) // m


def is_prime_power(b):
    for p in range(2, b + 1):
        if b % p == 0:
            while b % p == 0:
                b //= p
            return b == 1
    return False


def main():
    print("# b  adm  pp  fam  L  bands(s2)  log10|I_b|  log10|A_b|  #classes  M(b)")
    tot = {}
    for b in range(8, 141):
        m = b - 1
        target = (b * (b - 1) // 2) % m
        classes = [r for r in range(m) if (r * r + r ** 3) % m == target]
        ivs = intervals_I(b)
        nI = sum(hi - lo + 1 for (_, _, lo, hi) in ivs)
        nA = sum(count_class(lo, hi, r, m) for (_, _, lo, hi) in ivs for r in classes)
        adm = (b % 5 != 1) and (b % 4 != 3)
        pp = is_prime_power(b)
        k = b.bit_length() - 1
        fam = (b == 1 << k) and k >= 3 and k % 4 != 0
        M = Fraction(nA * (b - 1) * math.factorial(b), b ** b)
        Mf = float(M)
        l10 = lambda x: (math.log10(x) if x > 0 else float("-inf"))
        print(f"{b:4d} {int(adm)} {int(pp)} {int(fam)} {(b + 3) // 5:3d} "
              f"{','.join(str(s2) for (s2, _, _, _) in ivs) or '-':>8s} "
              f"{l10(nI):9.3f} {l10(nA):9.3f} {len(classes):4d} {Mf:.4e}")
        # consistency: admissibility as defined must agree with A_b nonempty from b >= 12
        if b >= 12 and (nA > 0) != adm:
            print(f"#   NOTE b={b}: admissible={adm} but |A_b|={nA}")
        for name, lo_b, hi_b in (("60-99", 60, 99), ("100-130", 100, 130), ("62-125", 62, 125), ("8-59", 8, 59)):
            if lo_b <= b <= hi_b:
                tot[name] = tot.get(name, 0.0) + Mf
    for name in ("8-59", "60-99", "62-125", "100-130"):
        s = tot.get(name, 0.0)
        print(f"# sum of M(b) over bases {name}: {s:.4f}   1-exp(-sum) = {1 - math.exp(-s):.4f}")


if __name__ == "__main__":
    main()
