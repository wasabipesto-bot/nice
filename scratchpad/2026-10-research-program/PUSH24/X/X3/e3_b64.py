"""X3 experiment E3: the coset relaxation at production bases 64 and 65.

1. Sample low-tree survivors N at depth k (uniform N < b^k, keep distinct certified digits); tabulate the
   coset sizes (b/g2, b/g3) of digit k of n^2, n^3 and the share of each class (exact arithmetic).
2. Node-level kill rate (certified set = the node's own 2k digits).
3. Pair-level kill rate under the uniform model: certified set = node's 2k digits plus (Ccert - 2k) further
   distinct digits drawn uniformly from the rest (Ccert = 37 at base 64: the join's certified digits per
   surviving pair, BX/ROUND3.md).  [model, not real high-end lists]
4. Domains one position further (digit k+1) for a few nodes: exact over all b^2 choices of digits k, k+1.
Usage: python3 -I e3_b64.py b k draws ccert seed
"""
import sys
import random
from math import gcd
from collections import Counter


def digit(x, i, b):
    return (x // b ** i) % b


def main(b, k, draws, ccert, seed):
    rng = random.Random(seed)
    sizes = Counter()
    nodekill = Counter()
    pairkill = Counter()
    kept = 0
    dom1 = Counter()
    for _ in range(draws):
        N = rng.randrange(1, b ** k)
        if N % b == 0:
            continue
        n2, n3 = N * N, N ** 3
        ds = [digit(n2, i, b) for i in range(k)] + [digit(n3, i, b) for i in range(k)]
        if len(set(ds)) < 2 * k:
            continue
        kept += 1
        a0 = N % b
        g2, g3 = gcd(2 * a0, b), gcd(3 * a0 * a0, b)
        sz = (b // g2, b // g3)
        sizes[sz] += 1
        D2 = set(range(digit(n2, k, b) % g2, b, g2))
        D3 = set(range(digit(n3, k, b) % g3, b, g3))
        C = set(ds)

        def dead(C):
            A, B = D2 - C, D3 - C
            return (not A) or (not B) or (len(A) == 1 and A == B)
        nodekill[sz] += dead(C)
        rest = [d for d in range(b) if d not in C]
        Cp = C | set(rng.sample(rest, ccert - 2 * k))
        pairkill[sz] += dead(Cp)
        if kept <= 6:
            s2, s3 = set(), set()
            for d in range(b * b):
                m = N + d * b ** k
                s2.add(digit(m * m, k + 1, b)); s3.add(digit(m ** 3, k + 1, b))
            dom1[(len(s2), len(s3))] += 1
    print(f"b={b} k={k} survivors={kept} of {draws}; certified-per-pair model {ccert}")
    tot_n = sum(nodekill.values()); tot_p = sum(pairkill.values())
    for sz, c in sorted(sizes.items()):
        print(f"  coset sizes {sz}: share {c/kept:.4f}  node-kill {nodekill[sz]/c:.5f}  pair-kill {pairkill[sz]/c:.5f}")
    print(f"  overall node-kill {tot_n/kept:.6f}  pair-kill {tot_p/kept:.6f}")
    print(f"  digit k+1 domain sizes (first nodes): {dict(dom1)}")


if __name__ == '__main__':
    a = sys.argv
    main(int(a[1]), int(a[2]), int(a[3]), int(a[4]), int(a[5]))
