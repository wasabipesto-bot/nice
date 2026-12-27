"""C4WQR: exhaustive check of the single-mask decomposition (Lemma SM of C4-WQR.md) on
complete lists X = [U/b, U), Y = [0, B) at small bases, against the pinned join_passes
of W3/c4a/pinned.py.

Decomposition: drop dead entries; prefix classes by key (set D(x), x mod (b-1)),
suffix classes by key (set E(y), y mod (b-1)); a pair of classes is kept iff the two
digit sets are disjoint and the residue sum is in R_b; inside a kept pair every pair
of entries has the same mask F = H u G, and the pair is listed iff n is in the length
interval and the window avoids F.  Also checked: the lower end of the x-range of (i),
x'(y) = ceil((n_lo - y)/B), takes at most two values, and likewise the upper end.
"""
import sys
from collections import defaultdict
sys.path.insert(0, "W3/c4a")
from pinned import (join_passes, D_list, E_list, root_len, length_interval, residues,
                    window_value, dig)


def run(b):
    L = root_len(b); s = L // 2; e = L - 2 * s; B = b ** s; U = b ** (s + e)
    lo, hi = length_interval(b); R = residues(b)
    X = range(U // b, U); Y = range(B)
    ref = {(x, y) for x in X for y in Y if join_passes(b, x, y)}
    pc = defaultdict(list); sc = defaultdict(list)
    for x in X:
        D = D_list(b, x)
        if len(set(D)) == len(D):
            pc[(frozenset(D), x % (b - 1))].append(x)
    for y in Y:
        E = E_list(b, y)
        if len(set(E)) == len(E):
            sc[(frozenset(E), y % (b - 1))].append(y)
    got = set(); kept = 0; maxF = 0
    for (H, r), xs in pc.items():
        for (G, r2), ys in sc.items():
            if H & G or (r + r2) % (b - 1) not in R:
                continue
            kept += 1
            F = H | G; maxF = max(maxF, len(F))
            for y in ys:
                for x in xs:
                    n = x * B + y
                    if lo <= n < hi:
                        W = window_value(b, x, y)
                        if not any(dig(b, W, i) in F for i in range(s)):
                            got.add((x, y))
    xl = {-((y - lo) // B) for y in Y}  # ceil((lo - y)/B)
    xh = {-((y - hi) // B) for y in Y}
    print(f"b={b} s={s} e={e} pairs={len(X)*len(Y)} Z={len(ref)} "
          f"prefix_classes={len(pc)} suffix_classes={len(sc)} kept_class_pairs={kept} "
          f"max|F|={maxF} decomposition_equal={got == ref} "
          f"distinct_lower_ends={len(xl)} distinct_upper_ends={len(xh)}")


for b in [int(a) for a in sys.argv[1:]]:
    run(b)
