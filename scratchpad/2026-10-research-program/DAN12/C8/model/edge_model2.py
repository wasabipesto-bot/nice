#!/usr/bin/env python3
"""Edge model, version 2: as edge_model.py, with the exact joint law of the top KT digits of n and of n^2
(KT = 2 by default) instead of one. Written 2026-12-01 before the base-30 count existed.
usage: edge_model2.py BASE [KT]"""
import sys
from math import factorial, isqrt, comb
from fractions import Fraction
from collections import Counter
from multiprocessing import Pool
sys.path.insert(0, __file__.rsplit("/", 1)[0] if "/" in __file__ else ".")
from edge_model import cand_range, ncand, low_law, level_weights

def top_law_k(b, kt):
    """exact joint law of (top kt digits of n, top kt digits of n^2) as label tuples, n uniform in the range"""
    lo, hi, l1, l2 = cand_range(b)
    p1, p2 = b ** (l1 - kt), b ** (l2 - kt)
    law = Counter()
    for v1 in range(lo // p1, hi // p1 + 1):
        a, z = max(lo, v1 * p1), min(hi, (v1 + 1) * p1 - 1)
        if a > z: continue
        for v2 in range(a * a // p2, z * z // p2 + 1):
            a2 = max(a, isqrt(v2 * p2 - 1) + 1)
            z2 = min(z, isqrt((v2 + 1) * p2 - 1))
            if a2 > z2: continue
            ds = []
            x = v1
            for _ in range(kt): ds.append(x % b); x //= b
            x = v2
            for _ in range(kt): ds.append(x % b); x //= b
            law[tuple(sorted(ds))] += z2 - a2 + 1
    tot = sum(law.values()); assert tot == hi - lo + 1, (tot, hi - lo + 1)
    return law, tot

def pair_state(labels):
    st = {}
    for d in labels:
        e, o = st.get(d // 2, (0, 0))
        st[d // 2] = (e + 1, o) if d % 2 == 0 else (e, o + 1)
    return tuple(sorted(st.items()))

G = {}
def work(chunk):
    b, m, tops = G['b'], G['m'], G['tops']
    cache = {}; P = Counter()
    for lkey, lw in chunk:
        ld = dict(lkey)
        for tkey, tw in tops:
            st = dict(ld)
            for pr, (e, o) in tkey:
                if pr in st:
                    e0, o0 = st[pr]; st[pr] = (e0 + e, o0 + o)
                else: st[pr] = (e, o)
            sig = tuple(sorted(st.values()))
            w = cache.get(sig)
            if w is None: w = cache[sig] = level_weights(sig, m - len(sig), m)
            if w:
                ww = lw * tw
                for j, v in w.items(): P[j] += ww * v
    return P

def model2(b, kt=2, procs=4):
    m = b // 2
    low, m3 = low_law(b)
    lows = Counter()
    for labels, c in low.items(): lows[pair_state(labels)] += c
    top, ttot = top_law_k(b, kt)
    tops = Counter()
    for labels, c in top.items(): tops[pair_state(labels)] += c
    G.update(b=b, m=m, tops=list(tops.items()))
    items = list(lows.items())
    chunks = [items[i::procs * 8] for i in range(procs * 8)]
    with Pool(procs) as pool: parts = pool.map(work, chunks)
    P = Counter()
    for p in parts: P.update(p)
    N = ncand(b)
    scale = Fraction(N * (b - 1), m3 * ttot * b ** (b - 6 - 2 * kt))
    return N, {j: float(P[j] * scale) for j in sorted(P)}, len(items), len(tops)

if __name__ == "__main__":
    b = int(sys.argv[1]); kt = int(sys.argv[2]) if len(sys.argv) > 2 else 2
    N, edge, nl, nt = model2(b, kt)
    m = b // 2
    print(f"b={b} candidates={N} top digits={kt} (low classes {nl}, top classes {nt})")
    for j in edge: print(f"  j={j} edge2={edge[j]:.2f}")
    print(f"  total={sum(edge.values()):.2f}  R_edge2 = {m*(m-1)*edge[0]/(4*edge[1]):.4f}")
