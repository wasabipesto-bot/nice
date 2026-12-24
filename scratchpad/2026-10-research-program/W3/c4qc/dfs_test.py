"""C4QC: depth-first search with backtracking for prefixes x (all n = s + e digits) whose two cylinder lists are
duplicate-free inside the zones Zsq = [a1, a1 + l1), Zcu = [a2, a2 + l2) (exact integers, pinned common_top).
Children are tried in random order; stops after `budget` nodes or `want` full prefixes. Reports the full prefixes
found (each re-checked: its own D(x) = the cylinder lists at depth n), nodes visited, and the deepest level reached.
Usage: python3 -I dfs_test.py b l1 l2 a1 a2 c_lo c_hi budget want seed
"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from check_q import root_len, forced
from tree_test import lists, valid

b, l1, l2, a1, a2, c_lo, c_hi, budget, want, seed = map(int, sys.argv[1:11])
L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; n = s + e
Zsq = set(range(a1, a1 + l1)); Zcu = set(range(a2, a2 + l2))
rnd = random.Random(seed)
found = []; nodes = 0; deepest = 0
stack = [(c, 1) for c in rnd.sample(range(c_lo, c_hi + 1), c_hi - c_lo + 1)]
while stack and nodes < budget and len(found) < want:
    X, j = stack.pop()
    nodes += 1
    sq, cu = lists(b, s, B, n, X, j)
    if not valid(sq, cu, Zsq, Zcu):
        continue
    deepest = max(deepest, j)
    if j == n:
        D = forced(b, X, 0)[2 * s:]
        assert D == sq + cu
        found.append((X, sq, cu))
        continue
    kids = list(range(b)); rnd.shuffle(kids)
    stack.extend((X * b + d, j + 1) for d in kids)
print(f"b={b} n={n} zones [{a1},{a1 + l1}) [{a2},{a2 + l2}) first digit {c_lo}..{c_hi}: nodes {nodes}, deepest {deepest}, "
      f"full prefixes found {len(found)}")
for X, sq, cu in found[:3]:
    print(f"  x={X} D_sq={sq} D_cu={cu}")
