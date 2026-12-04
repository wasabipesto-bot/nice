#!/usr/bin/env python3
"""Summarise chunks/*.out from the long run: coverage, CAND lines, decade table, extreme c and a."""
import sys, glob, math, os
from fractions import Fraction
d = sys.argv[1] if len(sys.argv) > 1 else 'chunks'
summ = {}; cands = []; topj = []; topk = []; incomplete = []
for f in sorted(glob.glob(os.path.join(d, 'c_*.out'))):
    lines = open(f).read().splitlines()
    if not lines or not lines[-1].startswith('DONE'):
        incomplete.append(f); continue
    for ln in lines:
        p = ln.split()
        if p[0] == 'CAND': cands.append(ln)
        elif p[0] == 'TOPJ': topj.append(tuple(map(int, p[1:])))
        elif p[0] == 'TOPK': topk.append(tuple(map(int, p[1:])))
        elif p[0] != 'DONE':
            b = int(p[0]); summ[b] = (int(p[1]), int(p[2]), int(p[3]), int(p[4]), int(p[5]), int(p[6]), int(p[7]), float(p[8]))
B = max(summ) if summ else 0
missing = [b for b in range(2, B + 1) if b % 5 != 1 and b not in summ]
print(f"incomplete chunks {incomplete}; bases summarised {len(summ)}; max base {B}; missing {missing[:10]}")
print(f"CAND lines {len(cands)}; last base with a CAND line {max((int(c.split()[1]) for c in cands), default=None)}")
open(os.path.join(d, '..', 'all_cands.txt'), 'w').write('\n'.join(cands) + '\n')
listed = [b for b, s in summ.items() if s[1] + s[3] >= s[0]]
print(f"bases with maxJ+maxK >= L: {len(listed)}, last {max(listed, default=None)}; total cpu-seconds {sum(s[7] for s in summ.values()):.0f}")
print("| b range | max J/L | max K/L | max (maxJ+maxK)/L | max maxJ/sqrt(b ln b) | max maxK/sqrt(b ln b) |")
print("|---|---|---|---|---|---|")
edges = [10, 100, 1000, 10000, 100001]
for lo, hi in zip(edges, edges[1:]):
    bs = [b for b in summ if lo <= b < hi and summ[b][0] >= 2]
    f = lambda k: max(summ[b][k] / summ[b][0] for b in bs)
    g = lambda k: max((summ[b][k] / math.sqrt(b * math.log(b)), b) for b in bs)
    jj = max((summ[b][1] + summ[b][3]) / summ[b][0] for b in bs)
    gj, gk = g(1), g(3)
    print(f"| {lo}–{min(hi, B + 1) - 1} | {f(1):.3f} | {f(3):.3f} | {jj:.3f} | {gj[0]:.2f} (b={gj[1]}) | {gk[0]:.2f} (b={gk[1]}) |")
def near(r, m):
    """smallest-|delta| fraction p/q (q <= 30) with q r = p m + delta"""
    best = min(((abs(q * r - round(q * r / m) * m), q) for q in range(1, 31)))
    q = best[1]; p = round(q * r / m)
    from math import gcd
    return f"{p}/{q}{'+' if q * r - p * m >= 0 else '-'}{abs(q * r - p * m)}/({q}m)"
def frac(x, m):
    for q in range(1, 31):
        p = round(x * q / m)
        if abs(Fraction(x, m) - Fraction(p, q)) <= Fraction(1, m):
            return f"{p}/{q}"
    return "-"
for name, T in (('J', topj), ('K', topk)):
    T = [t for t in T if t[0] >= 10000]
    T.sort(key=lambda t: -t[2] / math.sqrt(t[0]))
    print(f"top ten {name}/sqrt(b), b >= 10^4:")
    for b, x, val in T[:10]:
        print(f"  b={b} {'c' if name == 'J' else 'a'}={x} {name}={val} {name}/sqrt(b)={val / math.sqrt(b):.2f} {name}/L={val / summ[b][0]:.3f} x/m={x / (b - 1):.5f} frac={frac(x, b - 1)} | x^2/m mod 1 = {near(x * x % (b - 1), b - 1)} | x^3/m mod 1 = {near(x ** 3 % (b - 1), b - 1)}")
