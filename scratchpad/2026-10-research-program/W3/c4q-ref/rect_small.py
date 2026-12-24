"""Referee: largest all-pass rectangles of complete lists at small bases, exactly.

Graph: every valid prefix x (b^(L-s-1) <= x < b^(L-s)) against every suffix y < B, edge iff the pinned
JoinPasses holds (pinned_ref.join_passes). Exact method: the closed sets of one side are the nonempty
intersections of neighbourhoods; every common neighbourhood of k vertices of the other side is closed, so
F(k) = max |C| over closed C whose support (number of vertices adjacent to all of C) is >= k. Done from both
sides independently. Usage: python3 rect_small.py b [b ...]
"""
import sys, time
from pinned_ref import join_passes, valid_x_range, params


def closed_sets(nbr_masks):
    gens = [m for m in nbr_masks if m]
    seen = set(gens)
    stack = list(seen)
    while stack:
        c = stack.pop()
        for g in gens:
            d = c & g
            if d and d not in seen:
                seen.add(d)
                stack.append(d)
    return seen, gens


def frontier(nbr_masks):
    cs, gens = closed_sets(nbr_masks)
    best = {}
    stats = []
    for c in cs:
        size = bin(c).count("1")
        sup = sum(1 for g in gens if g & c == c)
        stats.append((sup, size))
        for k in range(1, sup + 1):
            if best.get(k, 0) < size:
                best[k] = size
    ks = sorted(best)
    F = [best[k] for k in ks]
    # make F nonincreasing (it already is: support >= k implies >= k-1), check
    for i in range(1, len(F)):
        assert F[i] <= F[i - 1]
    maxmin = max(min(sup, size) for sup, size in stats) if stats else 0
    prod_any = max(sup * size for sup, size in stats) if stats else 0
    prod2 = max([sup * size for sup, size in stats if sup >= 2 and size >= 2] or [0])
    return F, maxmin, prod_any, prod2, len(cs)


def run(b):
    t0 = time.time()
    lo, hi = valid_x_range(b)
    L, s, B = params(b)
    xs = list(range(lo, hi))
    ys = list(range(B))
    xi = {x: i for i, x in enumerate(xs)}
    Ny = [0] * len(ys)   # mask over x indices
    Nx = [0] * len(xs)   # mask over y indices
    edges = 0
    for i, x in enumerate(xs):
        for j, y in enumerate(ys):
            if join_passes(b, x, y):
                Ny[j] |= 1 << i
                Nx[i] |= 1 << j
                edges += 1
    Fy, mm1, pa1, p21, nc1 = frontier(Ny)   # F(k): largest |X| for k suffixes
    Fx, mm2, pa2, p22, nc2 = frontier(Nx)   # F'(j): largest |Y| for j prefixes
    print(f"b={b} L={L} s={s} |X|={len(xs)} |Y|={len(ys)} edges={edges} "
          f"live_x={sum(1 for m in Nx if m)} live_y={sum(1 for m in Ny if m)}")
    print(f"  F(k)  (k suffixes): {' '.join(map(str, Fy))}   closed sets {nc1}")
    print(f"  F'(j) (j prefixes): {' '.join(map(str, Fx))}   closed sets {nc2}")
    print(f"  max min(|X|,|Y|) = {mm1} (x-side closure) / {mm2} (y-side closure)")
    print(f"  max product any = {pa1}/{pa2}; both sides >= 2: {p21}/{p22}")
    print(f"  time {time.time() - t0:.1f} s")
    sys.stdout.flush()


if __name__ == "__main__":
    for a in sys.argv[1:]:
        run(int(a))
