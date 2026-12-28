#!/usr/bin/env python3
"""Referee B, PR 218: the occurrence bound (9) behind the concentration (10).

For a test of section 4 (slope a on the mesh b^-4 with ||q a|| >= 6/b for q <= sqrt b, intercept c,
second square digit e), count for each letter l the indices r in [0, b) at which l can be the
first or the second cube digit of floor(a(br+e+t)+c) mod b^2, t in [0,1). Exact rationals.
(9) needs: first cube slot O(1) indices, second cube slot at most about sqrt(b) indices.
Mutant (must fail): a slope with ||q a|| = 0 for some q <= sqrt(b) (a = p/q).
Also: the share of u in [1/2, 1) whose slope 3u/2 violates ||q 3u/2|| >= 10/b for some q <= sqrt b.
"""
import sys, resource, random, math
from fractions import Fraction as F
MEMCAP = 1_000_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (MEMCAP, MEMCAP)); CAP = "RLIMIT_AS set"
except Exception as exc:
    CAP = "RLIMIT_AS refused (" + type(exc).__name__ + "); scripts here use little memory"

def dist_int(x):
    f = x - math.floor(x)
    return min(f, 1 - f)

def ok8(a, b):
    return all(dist_int(q * a) >= F(6, b) for q in range(1, math.isqrt(b) + 1))

def counts(a, c, e, b):
    first, second = [0] * b, [0] * b
    for r in range(b):
        v0 = b * r + e
        m0 = math.floor(a * v0 + c)
        m1 = math.ceil(a * (v0 + 1) + c) - 1          # largest integer reached for t < 1
        fs, cs = set(), set()
        for m in range(m0, m1 + 1):
            mm = m % (b * b)
            fs.add(mm % b); cs.add(mm // b)
        for l in fs: second[l] += 1
        for l in cs: first[l] += 1
    return max(first), max(second)

def main():
    random.seed(20261228)
    print("memory:", CAP)
    for b in (401, 1009, 4001):
        mesh = b ** 4
        worst1 = worst2 = 0; tried = 0
        while tried < 20:
            a = F(random.randrange(mesh // 2, 2 * mesh), mesh)
            if not ok8(a, b):
                continue
            tried += 1
            c = F(random.randrange(0, b * b * mesh), mesh)
            e = random.randrange(b)
            m1, m2 = counts(a, c, e, b)
            worst1, worst2 = max(worst1, m1), max(worst2, m2)
        print("b=%d: 20 slopes with (8): max indices per letter, first cube slot %d, second cube slot %d (sqrt b = %.1f)"
              % (b, worst1, worst2, math.sqrt(b)))
        # mutant: a = p/q with small q
        q = 7
        a = F(7, q) + F(3, q)                         # 10/7, in [1/2, 2], ||7a|| = 0
        m1, m2 = counts(a, F(1, 3), 5, b)
        print("   mutant a=10/7 (fails (8)): first %d, second %d" % (m1, m2))
        # share of u in [1/2,1) violating ||q*3u/2|| >= 10/b, on a fine sample
        n = 20000; bad = 0
        for k in range(n):
            u = 0.5 + (k + 0.5) / (2 * n)
            al = 1.5 * u
            if any(dist_int(q * al) < 10 / b for q in range(1, math.isqrt(b) + 1)):
                bad += 1
        print("   share of u violating the slope condition: %.4f (b^-1/2 = %.4f)" % (bad / n, b ** -0.5))
        sys.stdout.flush()

if __name__ == "__main__":
    main()
