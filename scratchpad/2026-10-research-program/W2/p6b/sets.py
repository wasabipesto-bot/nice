#!/usr/bin/env python3
"""Small exponent sets for the cube-template families.
Lists 4-element sets {0 < s1 < s2 < s3} (s3 <= N) that are Sidon (all 2-element multiset sums distinct) and whose
3-element multiset sums have exactly one coincidence, with its type; and the B3 sets (no coincidence) of minimal
largest element, for sizes 3 and 4.  Usage: sets.py N"""
import itertools
import sys
from collections import defaultdict


def msums(S, k):
    d = defaultdict(list)
    for M in itertools.combinations_with_replacement(S, k):
        d[sum(M)].append(M)
    return d


def main():
    N = int(sys.argv[1])
    for size in (3, 4):
        best = None
        for rest in itertools.combinations(range(1, N + 1), size - 1):
            S = (0,) + rest
            if any(len(v) > 1 for v in msums(S, 2).values()):
                continue
            coinc = [v for v in msums(S, 3).values() if len(v) > 1]
            if not coinc and best is None:
                best = S
            if size == 4 and len(coinc) == 1 and len(coinc[0]) == 2 and S[-1] <= 12:
                print("one coincidence", S, coinc[0])
        print("B3 set of size", size, "with least max:", best)


if __name__ == "__main__":
    main()
