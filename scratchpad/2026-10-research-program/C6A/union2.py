# G(k) in O(m log m + m * #holes) operations: cube from its columns (union.py), square from its six lanes
# (rows of a lane are consecutive blocks of m values with periodic holes, PROOF Lemma 4.3), with the identity
# G = |S| + |C| - |C cap S|. Must agree with union.gap_union (checked in check.py).
import sys, os, bisect
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import cube_pieces, to_index_intervals, merge, size, W2, W3


def square_lanes(P, w2=W2):
    """Six lanes: (half, Y, n, holes) with lifted values Y + sigma (t m + r), t < n, r in [0,m) minus holes."""
    p, s, m = P['p'], P['s'], P['m']
    lanes = []
    for h_ in range(2):
        X = sorted(excluded_rows(P, 2, h_, w2))
        for l in range(3):
            n = (s - l + 2) // 3
            if n <= 0: continue
            Wt = predicted_W2(P, h_ * s + l)
            Y = Wt // p
            lanes.append((h_, Y, n, X))
    return lanes


def count_t(Y, sig, m, r, n, x1, x2):
    """#{t in [0, n): x1 <= Y + sig (t m + r) <= x2}."""
    if x1 > x2: return 0
    if sig == 1:
        lo = x1 - Y - r; hi = x2 - Y - r            # t m in [lo, hi]
    else:
        lo = Y - r - x2; hi = Y - r - x1
    tlo = max(0, -(-lo // m)); thi = min(n - 1, hi // m)
    return max(0, thi - tlo + 1)


def count_lifted(Y, sig, m, n, holes, x1, x2, par):
    """#{(t, r): r not in holes, L = Y + sig (t m + r) in [x1, x2], L % 2 == par (par None: any)}."""
    if sig == 1:
        A, B = Y, Y + n * m - 1
    else:
        A, B = Y - n * m + 1, Y
    lo, hi = max(A, x1), min(B, x2)
    if lo > hi: return 0
    if par is None:
        tot = hi - lo + 1
    else:
        a = lo + ((par - lo) % 2); tot = 0 if a > hi else (hi - a) // 2 + 1
    for r in holes:
        if par is not None and (Y + sig * r) % 2 != par:   # m even: parity of L is that of Y + sig r
            continue
        tot -= count_t(Y, sig, m, r, n, lo, hi)
    return tot


def lane_count(p, m, lane, lo, hi, par):
    """Number of digit values d in [lo, hi] (d % 2 == par if par is not None) produced by the lane."""
    h_, Y, n, holes = lane
    tot = 0
    if h_ == 0:
        sig = 1
        # digit = X1 for X1 <= p-2; X1 = p-1 gives digit p
        segs = [(max(lo, 0), min(hi, p - 2), par)]
        if lo <= p <= hi and (par is None or p % 2 == par):
            segs.append((p - 1, p - 1, None))
    else:
        sig = -1
        # digit = X1 + 1 for X1 >= 1 (X1 = 0 not used)
        segs = [(max(lo - 1, 1), min(hi - 1, p - 1), None if par is None else 1 - par)]
    for x1, x2, pr in segs:
        if x1 > x2: continue
        # X1 = L mod p, lifted L in the lane range; L in [x1 + q p, x2 + q p] for the q that can occur
        A = Y if sig == 1 else Y - n * m + 1
        B = Y + n * m - 1 if sig == 1 else Y
        for q in range(A // p, B // p + 1):
            prq = None if pr is None else (pr + q) % 2      # parity of L = X1 + q p, p odd
            tot += count_lifted(Y, sig, m, n, holes, x1 + q * p, x2 + q * p, prq)
    return tot


def lane_ranges_mod_p(p, m, lane):
    h_, Y, n, holes = lane
    A = Y if h_ == 0 else Y - n * m + 1
    B = A + n * m - 1
    out = []
    for q in range(A // p, B // p + 1):
        out.append((max(A, q * p) - q * p, min(B, q * p + p - 1) - q * p))
    return out


def gap_union_fast(P, w2=W2, w3=W3):
    p, s, m = P['p'], P['s'], P['m']
    cp, ncube, _ = cube_pieces(P, w3)
    lanes = square_lanes(P, w2)
    # square: lanes pairwise disjoint mod p and each shorter than p  =>  |S| = #used positions (Lemma 4.3)
    rngs = []
    for ln in lanes:
        assert ln[2] * m < p
        rngs.extend(lane_ranges_mod_p(p, m, ln))
    rngs.sort()
    for x, y in zip(rngs, rngs[1:]):
        assert x[1] < y[0], "square lanes overlap"
    nS = 0
    for ln in lanes:
        h_, Y, n, holes = ln
        nS += n * (m - len(holes))
        if h_ == 1:   # the X1 = 0 position, if in the lane, is not used
            nS -= lane_count_X1_zero(p, m, ln)
    # digit-space extents of the lanes (for pruning)
    ext = []
    for ln in lanes:
        for a, b_ in lane_ranges_mod_p(p, m, ln):
            if ln[0] == 0: ext.append((a, min(b_, p - 2) if b_ < p - 1 else p, ln))
            else: ext.append((a + 1, b_ + 1, ln))
    nC = 0; inter = 0
    for pi in (0, 1):
        C = merge(to_index_intervals(cp, pi))
        nC += size(C)
        for a, b_ in C:
            lo, hi = 2 * a + pi, 2 * b_ + pi
            for (ea, eb, ln) in ext:
                if eb < lo or ea > hi: continue
                pass
            seen = set()
            for (ea, eb, ln) in ext:
                if (eb < lo or ea > hi) and not (ln[0] == 0 and lo <= p <= hi): continue
                key = id(ln)
                if key in seen: continue
                seen.add(key)
                inter += lane_count(p, m, ln, lo, hi, pi)
    G = nS + nC - inter
    return dict(G=G, S=nS, C=nC, inter=inter, ncube=ncube)


def lane_count_X1_zero(p, m, lane):
    """1 if the lane (half 1) contains the X1 value 0 at a used position, else 0."""
    h_, Y, n, holes = lane
    A, B = Y - n * m + 1, Y
    tot = 0
    for q in range(A // p, B // p + 1):
        tot += count_lifted(Y, -1, m, n, holes, q * p, q * p, None)
    return tot


if __name__ == "__main__":
    from union import gap_union
    k = int(sys.argv[1]); j = int(sys.argv[2])
    P = setup(k, j, a_num=16, c_num=28, den=360)
    r2 = gap_union_fast(P)
    print(k, j, r2, r2['G'] / P['b'])
    if len(sys.argv) > 3:
        r1 = gap_union(P); print(r1, r1['G'] == r2['G'])
