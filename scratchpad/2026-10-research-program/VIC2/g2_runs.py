"""G2: multi-run repdigit roots = sparse roots with denominator p = b-1.
n = H*b^(L-1) + digits below in r constant runs (random digits, random switch points).
usage: g2_runs.py k r N seed"""
import sys, os, random, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *

k, r, N, seed = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); lo, hi = root_interval(k)
Hlo, Hhi = lo // b ** (L - 1), hi // b ** (L - 1)
rng = random.Random(seed)
rep = lambda m: (b ** m - 1) // (b - 1)


def build(H, cuts, ds):
    # cuts: increasing positions 0 = c0 < c1 < ... < cr = L-1 ; run j occupies [c_j, c_{j+1})
    n = H * b ** (L - 1)
    for j, d in enumerate(ds):
        n += d * rep(cuts[j + 1] - cuts[j]) * b ** cuts[j]
    return n


best = (0, None); vals = []
for _ in range(N):
    H = rng.randrange(Hlo, Hhi + 1)
    cuts = [0] + sorted(rng.sample(range(1, L - 1), r - 1)) + [L - 1]
    ds = [rng.randrange(b) for _ in range(r)]
    n = build(H, cuts, ds)
    if not (lo <= n < hi):
        continue
    v = D(n, k); vals.append(v)
    if v > best[0]:
        best = (v, (H, cuts, ds))
v, par = best
n = build(*par)
assert D_checked(n, k) == v and in_Ib(n, k)
print(f"k={k} r={r} N={len(vals)} mean={statistics.mean(vals)/b:.4f} sd={statistics.pstdev(vals)/b:.4f} best={v} ({v/b:.4f}) par={par}", flush=True)
