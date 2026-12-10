#!/usr/bin/env python3
"""Edge model with KL exact low digits and KT exact leading digits of n and n^2 (edge_model2 is KL = 3).
Written 2026-12-01 AFTER the base-30 count, to see what a fourth low digit does: not a frozen prediction.
usage: edge_model3.py BASE KL KT"""
import sys
sys.path.insert(0, __file__.rsplit("/", 1)[0] if "/" in __file__ else ".")
from math import comb
from fractions import Fraction
from collections import Counter
from multiprocessing import Pool
from edge_model import ncand, level_weights
from edge_model2 import top_law_k, pair_state, G, work

def low_law_k(b, kl):
    mk = b ** kl
    law = Counter()
    for t in range(mk):
        s = t * t % mk
        ds = []
        x = t
        for _ in range(kl): ds.append(x % b); x //= b
        x = s
        for _ in range(kl): ds.append(x % b); x //= b
        law[pair_state(ds)] += 1
    return law, mk

def model3(b, kl, kt, procs=4):
    m = b // 2
    lows, mk = low_law_k(b, kl)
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
    scale = Fraction(N * (b - 1), mk * ttot * b ** (b - 2 * kl - 2 * kt))
    return {j: float(P[j] * scale) for j in sorted(P)}, len(items), len(tops)

if __name__ == "__main__":
    b, kl, kt = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    edge, nl, nt = model3(b, kl, kt)
    m = b // 2
    print(f"b={b} low digits={kl} top digits={kt} (low classes {nl}, top classes {nt})")
    for j in edge: print(f"  j={j} edge3={edge[j]:.2f}")
    print(f"  total={sum(edge.values()):.2f}  R = {m*(m-1)*edge[0]/(4*edge[1]):.4f}")
