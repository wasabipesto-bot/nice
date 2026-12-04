#!/usr/bin/env python3
"""Second pass over chunks/: the c = a = b-3 family, and the best a != c pair, from TOPJ/TOPK lines (b >= 1000)."""
import glob, math
from collections import defaultdict
TJ = defaultdict(list); TK = defaultdict(list); S = {}
for f in sorted(glob.glob('chunks/c_*.out')):
    for ln in open(f):
        p = ln.split()
        if p[0] == 'TOPJ': TJ[int(p[1])].append((int(p[2]), int(p[3])))
        elif p[0] == 'TOPK': TK[int(p[1])].append((int(p[2]), int(p[3])))
        elif p[0] not in ('CAND', 'DONE'): S[int(p[0])] = int(p[1])
edges = [1000, 3000, 10000, 30000, 100001]
print("| b range | bases | J(b-3) is max J | min J(b-3)/L | max J/L, c != b-3 | max K/L, a != b-3 | max (J(c)+K(a))/L, a != c | bases with a!=c pair >= L |")
print("|---|---|---|---|---|---|---|---|")
worst = []
for lo, hi in zip(edges, edges[1:]):
    bs = [b for b in TJ if lo <= b < hi]
    top_is = sum(1 for b in bs if TJ[b][0][0] == b - 3)
    jb3 = [dict(TJ[b]).get(b - 3) for b in bs]
    minj3 = min((j / S[b] for j, b in zip(jb3, bs) if j is not None), default=float('nan'))
    missing3 = sum(1 for j in jb3 if j is None)
    j2 = max(max(j for c, j in TJ[b] if c != b - 3) / S[b] for b in bs)
    k2 = max(max(k for a, k in TK[b] if a != b - 3) / S[b] for b in bs)
    pair = []; npair = 0
    for b in bs:
        best = max((j + k, c, a) for c, j in TJ[b] for a, k in TK[b] if a != c)
        pair.append(best[0] / S[b]); npair += best[0] >= S[b]
        worst.append((best[0] / S[b], b, best[1], best[2]))
    print(f"| {lo}–{min(hi, 100001) - 1} | {len(bs)} | {top_is} | {minj3:.3f}{' (b-3 not in top10 at %d)' % missing3 if missing3 else ''} | {j2:.3f} | {k2:.3f} | {max(pair):.3f} | {npair} |")
worst.sort(reverse=True)
print("largest a != c pair sums at b >= 10^4:", [(round(w, 3), b, 'c=b-3' if c == b - 3 else c, 'a=b-3' if a == b - 3 else a) for w, b, c, a in worst if b >= 10000][:8])
