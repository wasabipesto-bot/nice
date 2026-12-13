"""G3: single block with a SMALL cube leading coefficient: n = H*b^(L-1) + d*rep(L-1) + t,
d chosen so that d^3 mod p is a small integer (|d^3 mod p| <= A), including d = 1, 2, p-1, ...
Stage 1: all H in the root range, all such d, t = 0. Stage 2: for the best 20 (H,d), t in [-T, T].
usage: g3_small.py k A T"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *

k, A, T = map(int, sys.argv[1:4])
b = 1 << k; L = L_of(b); p = b - 1; lo, hi = root_interval(k)
Hlo, Hhi = lo // b ** (L - 1), hi // b ** (L - 1)
rep = (b ** (L - 1) - 1) // p
ds = []
for d in range(1, p):
    c = pow(d, 3, p); c = c if c <= p // 2 else c - p
    if abs(c) <= A:
        ds.append((d, c))
res = []
for H in range(Hlo, Hhi + 1):
    for d, c in ds:
        n = H * b ** (L - 1) + d * rep
        if lo <= n < hi:
            res.append((D(n, k), H, d, c))
res.sort(reverse=True)
print(f"k={k} p={p} #d={len(ds)} stage1 members={len(res)} best={res[0]} ({res[0][0]/b:.4f}) median={res[len(res)//2][0]/b:.4f}")
print("  top10:", res[:10])
best = (0,)
for v, H, d, c in res[:20]:
    base = H * b ** (L - 1) + d * rep
    for t in range(-T, T + 1):
        n = base + t
        if lo <= n < hi:
            v2 = D(n, k)
            if v2 > best[0]:
                best = (v2, H, d, c, t)
n = best[1] * b ** (L - 1) + best[2] * rep + best[4]
assert D_checked(n, k) == best[0]
print(f"  stage2 best={best} ({best[0]/b:.4f})", flush=True)
