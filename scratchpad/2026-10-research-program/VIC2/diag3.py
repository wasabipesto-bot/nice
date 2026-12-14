"""Diagnose cube-string losses for n = H*b^E + rep(E) + t (E = L-1-e), any odd p = b-1.
Per gap string: length, distinct; pairwise overlaps; for each repeated value, which strings and the parabola
coordinate X (from the top-p-digit model) to see whether the loss is X<->-X, cross-string, or carry.
usage: diag3.py k e H t"""
import sys, os
from collections import Counter, defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e, H, t = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); p = b - 1; E = L - 1 - e; p2, p3 = p * p, p ** 3
n = H * b ** E + (b ** E - 1) // p + t
a = H * p + 1; beta = p * t - 1
assert n * p == a * b ** E + beta and in_Ib(n, k)
sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
W = 10
xis = {'c0': (a ** 3 * pow(b, 2 * E, p3) + 3 * a * a * beta * pow(b, E, p3) + 3 * a * beta * beta) % p3,
       'c1': (a ** 3 * pow(b, E, p3) + 3 * a * a * beta) % p3, 'c2': a ** 3 % p3}
lo_site = {'c0': 0, 'c1': E, 'c2': 2 * E}
occ = defaultdict(list); carry = Counter(); strs = {}
for nm, xi in xis.items():
    s0 = lo_site[nm]; x = xi; vals = []
    for rho in range(E - W):
        pos = s0 + E - 1 - rho
        dg = cu[pos]; y = x // p2
        if dg != y: carry[nm] += 1
        occ[dg].append((nm, rho)); vals.append(dg)
        x = x * b % p3
    strs[nm] = vals
print(f"k={k} p={p} E={E} D={D(n,k)} ({D(n,k)/b:.4f})")
for nm, v in strs.items():
    print(f"  {nm}: len {len(v)} distinct {len(set(v))} digit!=top-p-digit {carry[nm]} xi mod p {xis[nm] % p} xi1 {(xis[nm]//p) % p}")
nms = list(strs)
for i in range(3):
    for j in range(i + 1, 3):
        print(f"  overlap {nms[i]}.{nms[j]} = {len(set(strs[nms[i]]) & set(strs[nms[j]]))}")
kinds = Counter()
for dg, lst in occ.items():
    if len(lst) > 1:
        kinds[tuple(sorted(set(x[0] for x in lst)))] += len(lst) - 1
print('  repeats by strings involved:', dict(kinds))
# examples of within-string repeats
ex = [(dg, lst) for dg, lst in occ.items() if len(lst) > 1][:6]
for dg, lst in ex: print('   ', dg, lst)
