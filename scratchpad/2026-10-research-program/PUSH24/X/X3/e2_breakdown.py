"""X3 experiment E2: where the HALL1 kills of E1 come from, and what they are worth at bases 64 and 65.

For a low-tree node N at depth k (certified digits C = digits 0..k-1 of N^2, N^3, pairwise distinct), digit k
of n^2 over the subtree is the coset c2 + g2*Z_b, g2 = gcd(2 a0, b), and digit k of n^3 the coset
c3 + g3*Z_b, g3 = gcd(3 a0^2, b) (digit recursion, BLUEPRINT-6 D4.10).  HALL1 kills N when the two cosets
minus C admit no distinct pair.  Classes of kill:
  SING : a coset of size 1 (the digit is already constant on the subtree: a ramified extra certified digit)
  COSET: both cosets of size >= 2 and one of them lies inside C (or both reduce to one common value)
Mode 'exact' walks the whole tree (small b); mode 'sample' draws uniform random N < b^k and keeps the
survivors (large b).  Usage:
  python3 -I e2_breakdown.py exact b kmax maxnodes
  python3 -I e2_breakdown.py sample b k draws seed
"""
import sys
import random
from math import gcd
from collections import Counter


def digit(x, i, b):
    return (x // b ** i) % b


def certified(N, k, b):
    n2, n3 = N * N, N ** 3
    ds = [digit(n2, i, b) for i in range(k)] + [digit(n3, i, b) for i in range(k)]
    return ds


def classify(N, k, b, C):
    a0 = N % b
    g2, g3 = gcd(2 * a0, b), gcd(3 * a0 * a0, b)
    c2 = digit(N * N, k, b) % g2   # coset representative: digit k of N^2 mod g2 is fixed by N
    c3 = digit(N ** 3, k, b) % g3
    D2 = set(range(c2, b, g2)) - C
    D3 = set(range(c3, b, g3)) - C
    ok = bool(D2) and bool(D3) and not (len(D2) == 1 and D2 == D3)
    if ok:
        return None, (b // g2, b // g3)
    if b // g2 == 1 or b // g3 == 1:
        return 'SING', (b // g2, b // g3)
    return 'COSET', (b // g2, b // g3)


def check_coset_claim(N, k, b):
    # verify the coset description against direct enumeration of the b children
    a0 = N % b
    g2, g3 = gcd(2 * a0, b), gcd(3 * a0 * a0, b)
    s2 = {digit((N + d * b ** k) ** 2, k, b) for d in range(b)}
    s3 = {digit((N + d * b ** k) ** 3, k, b) for d in range(b)}
    return s2 == set(range(digit(N * N, k, b) % g2, b, g2)) and s3 == set(range(digit(N ** 3, k, b) % g3, b, g3))


def exact(b, kmax, maxnodes):
    level = [N for N in range(1, b) if (N * N) % b != (N ** 3) % b]
    for k in range(1, kmax + 1):
        if not level or len(level) > maxnodes:
            break
        kills, sizes = Counter(), Counter()
        nxt = []
        bad = 0
        for N in level:
            C = set(certified(N, k, b))
            kind, sz = classify(N, k, b, C)
            kills[kind] += 1
            sizes[sz] += 1
            if not check_coset_claim(N, k, b):
                bad += 1
            for d in range(b):
                m = N + d * b ** k
                s, c = digit(m * m, k, b), digit(m ** 3, k, b)
                if s != c and s not in C and c not in C:
                    nxt.append(m)
        n = len(level)
        print(f"b={b} k={k} nodes={n} SING {kills['SING']/n:.4f} COSET {kills['COSET']/n:.4f} "
              f"coset-claim failures {bad}; (|sq|,|cu|) sizes {dict(sizes.most_common(5))}")
        level = nxt


def sample(b, k, draws, seed):
    rng = random.Random(seed)
    kept = 0
    kills, sizes = Counter(), Counter()
    look = 0
    bad = 0
    for _ in range(draws):
        N = rng.randrange(1, b ** k)
        if N % b == 0:
            continue
        ds = certified(N, k, b)
        if len(set(ds)) < 2 * k:
            continue
        kept += 1
        C = set(ds)
        kind, sz = classify(N, k, b, C)
        kills[kind] += 1
        sizes[sz] += 1
        if kept <= 200 and not check_coset_claim(N, k, b):
            bad += 1
    print(f"b={b} k={k} draws={draws} survivors={kept} SING {kills['SING']/max(kept,1):.5f} "
          f"COSET {kills['COSET']/max(kept,1):.5f} ({kills['SING']}, {kills['COSET']}) coset-claim failures {bad}; "
          f"sizes {dict(sizes.most_common(6))}")


if __name__ == '__main__':
    if sys.argv[1] == 'exact':
        exact(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]))
    else:
        sample(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]))
