"""X3 experiment E1: set-valued domains beyond the certified depth of the low-end tree, plus Hall.

For each base b and depth k, walk the low-end digit tree exactly: nodes N < b^k (a0 != 0) whose 2k certified
digits (digits 0..k-1 of N^2 and N^3) are pairwise distinct.  For each surviving node compute

  dom(p, j)  = set of values digit_{k+j}(n^p) takes over ALL n = N mod b^k      (p = 2, 3; j = 0, 1)
               (j = 0 by enumerating the b choices of digit k; j = 1 by enumerating the b^2 choices of
                digits k, k+1 -- exact, since digit k+j of n^p depends only on n mod b^(k+j+1))

and the following tests, all sound (a nice n in the subtree passes them):

  EXACT    : certified digits distinct (the tree's own test; every node counted here passes it)
  HALL1    : positions {sq_k, cu_k} with domains dom(.,0) minus certified set admit distinct representatives
  HALL2    : positions {sq_k, cu_k, sq_k+1, cu_k+1} with product domains, same
  LOOK1    : some child (digit k chosen) survives the exact test at depth k+1  (= the joint one-level domain;
             the best any relaxation of positions k can do)

Reported: nodes, fraction killed by HALL1 / HALL2 / LOOK1, and the domain-size histogram for j = 0, 1.
Usage: python3 -I e1_domains.py b kmax [maxnodes]
"""
import sys
from itertools import combinations
from collections import Counter


def digit(x, i, b):
    return (x // b ** i) % b


def has_sdr(domains):
    # Hall's condition by brute force over subsets (at most 4 positions)
    m = len(domains)
    for r in range(1, m + 1):
        for sub in combinations(domains, r):
            u = set()
            for d in sub:
                u |= d
            if len(u) < r:
                return False
    return True


def run(b, kmax, maxnodes):
    level = [N for N in range(1, b)]  # depth 1 candidates
    level = [N for N in level if (N * N) % b != (N ** 3) % b]
    k = 1
    kmax = min(kmax, (2 * b) // 5 - 2)  # positions k, k+1 must exist in n^2 (len ~ 2b/5)
    while k <= kmax and level:
        if len(level) > maxnodes:
            print(f"b={b} k={k}: {len(level)} nodes > maxnodes, stop")
            break
        bk = b ** k
        killed = Counter()
        domsz0 = Counter()
        domsz1 = Counter()
        nxt = []
        for N in level:
            n2, n3 = N * N, N ** 3
            C = set(digit(n2, i, b) for i in range(k)) | set(digit(n3, i, b) for i in range(k))
            # j = 0 domains and children
            d2, d3 = set(), set()
            child_ok = False
            for d in range(b):
                m = N + d * bk
                s, c = digit(m * m, k, b), digit(m ** 3, k, b)
                d2.add(s); d3.add(c)
                if s != c and s not in C and c not in C:
                    child_ok = True
                    nxt.append(m)
            domsz0[(len(d2), len(d3))] += 1
            h1 = has_sdr([d2 - C, d3 - C])
            # j = 1 domains
            e2, e3 = set(), set()
            for d in range(b * b):
                m = N + d * bk
                e2.add(digit(m * m, k + 1, b)); e3.add(digit(m ** 3, k + 1, b))
            domsz1[(len(e2), len(e3))] += 1
            h2 = has_sdr([d2 - C, d3 - C, e2 - C, e3 - C])
            killed['HALL1'] += (not h1)
            killed['HALL2'] += (not h2)
            killed['LOOK1'] += (not child_ok)
        n = len(level)
        print(f"b={b} k={k} nodes={n} killed: HALL1 {killed['HALL1']/n:.4f}  HALL2 {killed['HALL2']/n:.4f}"
              f"  LOOK1 {killed['LOOK1']/n:.4f}")
        print(f"   dom j=0 (|sq|,|cu|): {dict(domsz0.most_common(6))}")
        print(f"   dom j=1 (|sq|,|cu|): {dict(domsz1.most_common(6))}")
        level = nxt
        k += 1


if __name__ == '__main__':
    b = int(sys.argv[1]); kmax = int(sys.argv[2])
    maxnodes = int(sys.argv[3]) if len(sys.argv) > 3 else 20000
    run(b, kmax, maxnodes)
