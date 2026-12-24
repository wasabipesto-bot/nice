"""C4QC test of the lead: digit-by-digit search for prefixes whose two commonTop lists are duplicate-free inside
interval zones (exact integers, pinned common_top of check_q.py).

A node is a string X of j leading digits of x (x has n = s + e digits); its cylinder is
[X b^(n-j), (X+1) b^(n-j) - 1]; by Lemma T1 of C4.4 [L] the common leading digits (capped at s) of the squares and of
the cubes of the cylinder's ends, times B, are an initial segment of D(x) for every x in the cylinder. The node is
valid if both lists are duplicate-free, the square list lies in Zsq and the cube list in Zcu (disjoint intervals of
digit values). For each node visited, all b children are evaluated exactly.

Mode 'greedy': R random descents (random valid child each step, restart-free); report the depth reached, the final
list lengths, and the minimum and mean number of valid children by depth.
Usage: python3 -I tree_test.py b l1 l2 R seed [a1 a2 c_lo c_hi]  (first digit of x restricted to [c_lo, c_hi])   (zones [a1, a1+l1) and [a2, a2+l2); default a1 = 1,
a2 = b - l2)
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, common_top


def lists(b, s, B, n, X, j):
    lo = X * b ** (n - j); hi = (X + 1) * b ** (n - j) - 1
    u, v = lo * B, hi * B + B - 1
    return common_top(b, u * u, v * v, s), common_top(b, u ** 3, v ** 3, s)


def valid(sq, cu, Zsq, Zcu):
    both = sq + cu   # D(x) must have no repeat across the two lists as well
    return (len(set(both)) == len(both)
            and all(d in Zsq for d in sq) and all(d in Zcu for d in cu))


def main():
    b, l1, l2, R, seed = map(int, sys.argv[1:6])
    L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; n = s + e
    a1 = int(sys.argv[6]) if len(sys.argv) > 6 else 1
    a2 = int(sys.argv[7]) if len(sys.argv) > 7 else b - l2
    Zsq = set(range(a1, a1 + l1)); Zcu = set(range(a2, a2 + l2))
    c_lo = int(sys.argv[8]) if len(sys.argv) > 8 else 1
    c_hi = int(sys.argv[9]) if len(sys.argv) > 9 else b - 1
    rnd = random.Random(seed)
    mins = {}; sums = {}; cnts = {}; depths = []; lens = []; zero_at = {}
    for r in range(R):
        X, j = 0, 0
        while j < n:
            kids = []
            for d in (range(c_lo, c_hi + 1) if j == 0 else range(b)):
                sq, cu = lists(b, s, B, n, X * b + d, j + 1)
                if valid(sq, cu, Zsq, Zcu):
                    kids.append((X * b + d, sq, cu))
            k = len(kids)
            mins[j] = min(mins.get(j, 10 ** 9), k); sums[j] = sums.get(j, 0) + k; cnts[j] = cnts.get(j, 0) + 1
            if k == 0:
                zero_at[j] = zero_at.get(j, 0) + 1
                break
            X, sq, cu = rnd.choice(kids); j += 1
        depths.append(j)
        lens.append((len(sq), len(cu)) if j > 0 else (0, 0))
    full = sum(1 for d in depths if d == n)
    print(f"b={b} s={s} e={e} n={n} zones: squares {a1}..{a1 + l1 - 1}, cubes {a2}..{a2 + l2 - 1}; descents {R}; "
          f"reached full depth: {full}; dead ends by depth: {dict(sorted(zero_at.items()))}")
    print("  final list lengths (sq, cu) of full descents:", sorted(set(l for l, d in zip(lens, depths) if d == n))[:12])
    print("  children by depth (min / mean):", ' '.join(f"{j}:{mins[j]}/{sums[j] / cnts[j]:.1f}" for j in sorted(mins)))


if __name__ == '__main__':
    main()
