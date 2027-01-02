"""Referee B, pull request 362. Certified lower bound for vol(E) over ALL alphabets at a given b, and an
adversarial alphabet (lazy marginal greedy) giving an upper bound for the minimum.

For a letter a let w(a) = total length of the cells whose square digit is a + total length of the cells
whose cube digit is a.  Omitting D removes at most sum_{a in D} w(a) from the distinct-digit volume F, so
   min over #D <= k of vol(E) >= F - (sum of the k largest w(a))      (k = floor(3b/10)),
for every Z omitting at most 3b/10 letters of {0..b-1}.  Errors: each length to 10^-57, sums over n cells.
Usage: python3 large.py b1 b2 ...
"""
import os
import sys
import heapq
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from decimal import Decimal
from cells import cells, check_cells

TARGET = Decimal(3) / 800


def run(b):
    cs = cells(b)
    bad = check_cells(b, cs) if b <= 20000 else -1
    k = (3 * b) // 10
    n = len(cs)
    err = Decimal(10) ** (-56) * n
    w = {}
    F = Decimal(0)
    eq = Decimal(0)
    bylet = {}
    for i, (l, r, x, y) in enumerate(cs):
        ln = r - l
        w[x] = w.get(x, 0) + ln
        w[y] = w.get(y, 0) + ln
        bylet.setdefault(x, []).append(i)
        bylet.setdefault(y, []).append(i)
        if x != y:
            F += ln
        else:
            eq += ln
    top = sorted(w.values(), reverse=True)[:k]
    L = F - sum(top)
    # lazy marginal greedy
    alive = [cs[i][2] != cs[i][3] for i in range(n)]
    lens = [cs[i][1] - cs[i][0] for i in range(n)]
    heap = [(-float(w[a]), a) for a in w]
    heapq.heapify(heap)
    D = []
    while len(D) < k and heap:
        negg, a = heapq.heappop(heap)
        g = sum(float(lens[i]) for i in bylet[a] if alive[i])
        if heap and g < -heap[0][0] - 1e-300:
            heapq.heappush(heap, (-g, a))
            continue
        D.append(a)
        for i in bylet[a]:
            alive[i] = False
    Ds = set(D)
    vg = sum(lens[i] for i in range(n) if cs[i][2] != cs[i][3] and cs[i][2] not in Ds and cs[i][3] not in Ds)
    print(f"b={b} k={k} cells={n} badcells={bad} F(distinct-digit vol)={F:.12f} equal={eq:.3e} "
          f"certified min vol(E) >= {L - err:.12f} (>=3/800: {L - err >= TARGET}); "
          f"greedy adversary vol(E) = {vg:.12f}; ratio b*min-cell-unused n/a", flush=True)


if __name__ == "__main__":
    for a in sys.argv[1:]:
        run(int(a))
