"""C4QC test of the lead's one-step count, independent of any history (exact integers, pinned common_top).
At K random nodes of depth j (the first digit of x in [c_lo, c_hi], the other j - 1 digits uniform), compute the
cylinder lists of the node and of its b children; for each child the NEW entries (beyond the node's list lengths).
Count the children whose new square entries lie in Zsq = [a1, a1 + l1) and new cube entries in Zcu = [a2, a2 + l2)
(no distinctness test). Report: mean number of new entries per child; min, mean and the share of nodes with count 0;
and l1*l2/b for comparison.
Usage: python3 -I onestep_test.py b l1 l2 a1 a2 c_lo c_hi j K seed
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len
from tree_test import lists

b, l1, l2, a1, a2, c_lo, c_hi, j, K, seed = map(int, sys.argv[1:11])
L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; n = s + e
Zsq = set(range(a1, a1 + l1)); Zcu = set(range(a2, a2 + l2))
rnd = random.Random(seed)
counts = []; newsq = newcu = 0
for _ in range(K):
    X = rnd.randint(c_lo, c_hi)
    for _ in range(j - 1):
        X = X * b + rnd.randrange(b)
    sq0, cu0 = lists(b, s, B, n, X, j)
    c = 0
    for d in range(b):
        sq, cu = lists(b, s, B, n, X * b + d, j + 1)
        ns, nc = sq[len(sq0):], cu[len(cu0):]
        newsq += len(ns); newcu += len(nc)
        if all(v in Zsq for v in ns) and all(v in Zcu for v in nc):
            c += 1
    counts.append(c)
print(f"b={b} j={j} first digit {c_lo}..{c_hi} zones [{a1},{a1 + l1}) [{a2},{a2 + l2}): l1*l2/b={l1 * l2 / b:.1f}; "
      f"new entries per child sq {newsq / (K * b):.2f} cu {newcu / (K * b):.2f}; count min {min(counts)} "
      f"mean {sum(counts) / K:.1f} zero-share {sum(1 for c in counts if c == 0) / K:.2f}; deciles "
      f"{sorted(counts)[::max(1, K // 10)]}")
