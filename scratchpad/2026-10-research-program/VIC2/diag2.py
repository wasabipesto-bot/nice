"""Window diagnostic for n = H*b^E + rep(E) + t (E given by e: E = L-1-e).
usage: diag2.py k e H t"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e, H, t = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); p = b - 1; E = L - 1 - e
n = H * b ** E + (b ** E - 1) // p + t
assert in_Ib(n, k)
sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
w = 6
def gap(lst, s0, s1): return [lst[i] for i in range(min(s1, len(lst)) - 1, s0 + w - 1, -1)]
S = {'s0': gap(sq, 0, E), 's1': gap(sq, E, 2 * E), 'c0': gap(cu, 0, E), 'c1': gap(cu, E, 2 * E), 'c2': gap(cu, 2 * E, 3 * E)}
allv = set(sq) | set(cu)
inwin = set(x for nm in S for x in S[nm])
print(f"k={k} D={len(allv)} ({len(allv)/b:.4f}); values from gap strings {len(inwin)}; positions in gaps {sum(len(v) for v in S.values())} of {len(sq)+len(cu)}")
for nm, v in S.items(): print(f"  {nm}: len {len(v)} distinct {len(set(v))}")
nm = list(S)
for i in range(5):
    print('  ' + ' '.join(f"{nm[i]}.{nm[j]}={len(set(S[nm[i]]) & set(S[nm[j]]))}" for j in range(i + 1, 5)))
sqset = set(S['s0']) | set(S['s1']); cuset = set(S['c0']) | set(S['c1']) | set(S['c2'])
print(f"  square-gap set {len(sqset)}, cube-gap set {len(cuset)}, intersection {len(sqset & cuset)} (independent model {len(sqset)*len(cuset)/b:.0f})")
