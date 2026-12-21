#!/usr/bin/env python3
"""Stratified random sample of the 12,000,000 admissible bases b in [1,000,001, 16,000,000], b % 5 != 1.  (Python 3)

    python3 -I sample_bases.py sample [PER]                 > sample_bases.txt   (PER per stratum, default 1200)
    python3 -I sample_bases.py order LIST [LIST ...]        > work_order.txt     (union of the lists, shuffled)

Strata: 100 of equal width 150,000: stratum s = (1,000,000 + 150,000 s, 1,000,000 + 150,000 (s + 1)], each holding
exactly 120,000 admissible bases.  In stratum s, PER bases are drawn without replacement by a partial Fisher-Yates
shuffle of the stratum's 120,000 admissible bases, driven by SplitMix64 (written out below) seeded with
SEED * 256 + s, SEED = 20261221.  Each stratum has its own stream, so the first 600 (or 300) draws of a stratum
are the same whatever PER is: the 60,000- and 30,000-base samples are subsets of the 120,000-base sample.
Output of "sample": one base per line, ascending.  "order": the sorted union of the given lists (one base per line,
duplicates removed), shuffled by the same Fisher-Yates with seed SEED * 256 + 255; the run's driver deals it out
round-robin to its workers, so the bases finished at any moment are a random part of the list."""
import sys

SEED = 20261221
M64 = (1 << 64) - 1
LO, WIDTH, NSTRATA = 1000000, 150000, 100


class SplitMix64:
    def __init__(self, seed):
        self.s = seed & M64

    def next(self):
        self.s = (self.s + 0x9E3779B97F4A7C15) & M64
        z = self.s
        z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & M64
        z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
        return z ^ (z >> 31)

    def below(self, n):
        """Uniform integer in [0, n) by rejection (no modulo bias)."""
        limit = (1 << 64) - ((1 << 64) % n)
        while True:
            z = self.next()
            if z < limit:
                return z % n


def partial_shuffle(n, k, rng):
    """First k entries of a Fisher-Yates shuffle of range(n), in draw order (implicit array, swaps in a dict)."""
    swapped = {}
    out = []
    for i in range(k):
        j = i + rng.below(n - i)
        vi, vj = swapped.get(i, i), swapped.get(j, j)
        swapped[j] = vi
        swapped[i] = vj
        out.append(vj)
    return out


def stratum_base(s, k):
    """k-th (0-based) admissible base of stratum s: the stratum starts after lo = 1,000,000 + 150,000 s (lo % 5 == 0);
    in each run of five lo + 5q + 1 .. lo + 5q + 5 the first (== 1 mod 5) is skipped."""
    lo = LO + WIDTH * s
    return lo + 5 * (k // 4) + 2 + (k % 4)


def sample(per):
    bases = []
    nadm = WIDTH * 4 // 5
    for s in range(NSTRATA):
        rng = SplitMix64(SEED * 256 + s)
        got = [stratum_base(s, k) for k in partial_shuffle(nadm, per, rng)]
        lo, hi = LO + WIDTH * s, LO + WIDTH * (s + 1)
        assert len(set(got)) == per and all(lo < b <= hi and b % 5 != 1 for b in got)
        bases.extend(got)
    bases.sort()
    assert len(set(bases)) == len(bases) == per * NSTRATA
    return bases


def main():
    a = sys.argv[1:]
    if a and a[0] == 'sample' and len(a) <= 2:
        per = int(a[1]) if len(a) == 2 else 1200
        if not 1 <= per <= WIDTH * 4 // 5:
            sys.exit('PER out of range')
        sys.stdout.write(''.join('%d\n' % b for b in sample(per)))
    elif a and a[0] == 'order' and len(a) >= 2:
        u = set()
        for fn in a[1:]:
            for line in open(fn):
                if line.strip():
                    b = int(line)
                    assert 1000000 < b <= 16000000 and b % 5 != 1, b
                    u.add(b)
        lst = sorted(u)
        rng = SplitMix64(SEED * 256 + 255)
        for i in range(len(lst) - 1, 0, -1):
            j = rng.below(i + 1)
            lst[i], lst[j] = lst[j], lst[i]
        sys.stdout.write(''.join('%d\n' % b for b in lst))
    else:
        sys.exit(__doc__)


main()
