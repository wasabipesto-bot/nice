# pay.py: the residue 3s = -1 (type d = 2) paid by the plain residues, level i even (P1T-EVEN.md §4).
# Input: evenlp.py output with PAIR lines (pair lower bounds as polynomials in q, valid from Qvalid on).
# Inequality (sufficient for sum over R_i u Y_i of (Lb - 2i) >= 0, given every other type's pairs >= 0):
#   nplain(q) * LB(q) * P_c(q) + UB(q) * P'_c'(q) >= 0   for every plain class c and every d = 2 class c',
# nplain = q - 2 - sum_{d=1}^{2i-1} phi(d), LB = lower bound for #Y_{i-2}(r0) at a non-special even r0,
# UB = b^{i-3} / 2^{j-1} = upper bound for #Y_{i-2}(r0*), j = (i-2)/2.
# Q* = least integer Q such that every such polynomial, written in t = q - Q, has all coefficients >= 0.
import sys, re
from fractions import Fraction as Fr
from math import gcd
def phi(n): return sum(1 for k in range(1, n + 1) if gcd(k, n) == 1)
def padd(a, b):
    n = max(len(a), len(b)); return [(a[k] if k < len(a) else 0) + (b[k] if k < len(b) else 0) for k in range(n)]
def pmul(a, b):
    r = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): r[i + j] += x * y
    return r
def shift(p, Q):          # coefficients of p(Q + t) in t
    r = [Fr(0)]
    for c in reversed(p): r = padd(pmul(r, [Fr(Q), Fr(1)]), [c])
    return r
i = int(sys.argv[1]); fn = sys.argv[2]
P = {}; Qvalid = 0; thr = {}
for line in open(fn):
    m = re.match(r'\s*PAIR i=(\d+) d=(\S+) w=(\d+) y=(\d+) P=(\[.*?\]) .*Qvalid=(\d+)', line)
    if m and int(m.group(1)) == i:
        d = m.group(2); P.setdefault(d, []).append([Fr(x) for x in eval(m.group(5))])
        if d in ('inf', '2'): Qvalid = max(Qvalid, int(m.group(6)))
    m = re.match(r'i=(\d+) type=(\S+): threshold Q = (\d+)', line)
    if m and int(m.group(1)) == i: thr[m.group(2)] = int(m.group(3))
j = (i - 2) // 2
nplain = [Fr(-2 - sum(phi(d) for d in range(1, 2 * i))), Fr(1)]
LB = [Fr(1)]
for k in range(2, j + 1): LB = pmul(LB, [Fr(-(8 * (k - 1) + 2)), Fr(1)])
for k in range(j + 1, i - 1): LB = pmul(LB, [Fr(-(8 * (k - 1) + 2)), Fr(2)])
UB = [Fr(0)] * (i - 3) + [Fr(2) ** (i - 3) / Fr(2) ** (j - 1)]
polys = [padd(pmul(pmul(nplain, LB), pc), pmul(UB, p2)) for pc in P['inf'] for p2 in P['2']]
def ok(Q): return all(all(c >= 0 for c in shift(p, Q)) for p in polys)
lo, hi = 0, 1
while not ok(hi): hi *= 2
while lo < hi:
    m = (lo + hi) // 2
    if ok(m): hi = m
    else: lo = m + 1
others = {d: t for d, t in thr.items() if d != '2'}
print(f"i={i}: nplain = q - {-nplain[0]}; LB = {[str(c) for c in LB]}; UB = {UB[-1]} q^{i-3}")
print(f"i={i}: pay inequality holds for every q >= Q* = {lo} (shifted-coefficient test, {len(polys)} polynomials)")
print(f"i={i}: thresholds of the other types {others}; validity of the plain and d=2 pair bounds from q >= {Qvalid}")
print(f"i={i}: level {i} for b = 2q holds for every prime q >= {max([lo, Qvalid] + list(others.values()))}")
