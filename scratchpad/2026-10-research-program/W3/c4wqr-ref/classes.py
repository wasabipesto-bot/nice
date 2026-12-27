"""Referee: how large are one-key alive classes, and range-free single-mask (SM) inputs,
at small bases (complete lists)?  For each b: alive counts, the largest prefix class
(band part) and suffix class, and the largest t such that some compatible pair of a band
prefix class and a suffix class has both sides >= t (that is, the largest range-free SM
input with min side t made of whole classes; every range-free SM input lies inside one
such pair).  tau_b(delta) = (b 2^b)^(1 - 2 delta) printed for comparison.
Usage: classes.py b [b ...]"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collections import defaultdict
from rdefs import params, Dl, El, nlo_nhi, Rb

for b in [int(a) for a in sys.argv[1:]]:
    L, s, e, B, U = params(b)
    lo, hi = nlo_nhi(b)
    R = Rb(b)
    m = b - 1
    pc, sc = defaultdict(int), defaultdict(int)
    ax = ay = 0
    for x in range(U // b, U):
        if not (lo <= x * B and x * B + B - 1 < hi):
            continue
        D = Dl(b, x)
        if len(set(D)) == len(D):
            ax += 1
            pc[(frozenset(D), x % m)] += 1
    for y in range(B):
        E = El(b, y)
        if len(set(E)) == len(E):
            ay += 1
            sc[(frozenset(E), y % m)] += 1
    best = 0
    t = 1
    while True:
        P = [(k, v) for k, v in pc.items() if v >= t]
        S = [(k, v) for k, v in sc.items() if v >= t]
        ok = any(not (H & G) and (r1 + r2) % m in R for (H, r1), _ in P for (G, r2), _ in S)
        if not ok:
            break
        best = t
        t += 1
    taus = " ".join(f"tau({d})={(b * 2 ** b) ** (1 - 2 * d):.3g}" for d in (0.1, 0.25, 0.4, 0.45))
    print(f"b={b} s={s} e={e} band-alive prefixes={ax} alive suffixes={ay} KX={len(pc)} KY={len(sc)} "
          f"max prefix class={max(pc.values(), default=0)} max suffix class={max(sc.values(), default=0)} "
          f"largest min side of a compatible class pair={best}  {taus}")
