"""Diagnostic: structure of the gap strings of single-block roots n = H*b^(L-1) + d*rep(L-1) + t.
Checks: square strings are APs mod p with difference ±d^2-ish, cube strings have constant second difference
(mod p, up to carries); reports per-window distinct counts and overlaps.
usage: diag1.py k H d t"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
from collections import Counter

k, H, d, t = map(int, sys.argv[1:5])
b = 1 << k; L = L_of(b); p = b - 1
rep = lambda m: (b ** m - 1) // p
n = H * b ** (L - 1) + d * rep(L - 1) + t
assert in_Ib(n, k)
sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
E = L - 1
print(f"k={k} p={p} L={L} D={D(n,k)} ({D(n,k)/b:.4f}) len sq={len(sq)} cu={len(cu)}")
# gaps: square sites 0, E, 2E ; cube sites 0, E, 2E, 3E ; skip w=6 digits above each site
w = 6
def gap(lst, s0, s1):  # positions s0+w .. s1-1, read from top (rho=0 at s1-1)
    return [lst[i] for i in range(min(s1, len(lst)) - 1, s0 + w - 1, -1)]
strings = {'s0': gap(sq, 0, E), 's1': gap(sq, E, 2 * E), 'c0': gap(cu, 0, E), 'c1': gap(cu, E, 2 * E), 'c2': gap(cu, 2 * E, 3 * E)}
for name, s in strings.items():
    d1 = [(s[i + 1] - s[i]) % p for i in range(len(s) - 1)]
    d2 = [(d1[i + 1] - d1[i]) % p for i in range(len(d1) - 1)]
    c1 = Counter(d1).most_common(2); c2 = Counter(d2).most_common(3)
    print(f"{name}: len={len(s)} distinct={len(set(s))} top 1st-diff={c1} top 2nd-diff={c2}")
names = list(strings)
for i in range(len(names)):
    for j in range(i + 1, len(names)):
        print(f"  overlap {names[i]}.{names[j]} = {len(set(strings[names[i]]) & set(strings[names[j]]))}")
print('d mod p', d % p, 'd^2', d * d % p, 'd^3', pow(d, 3, p), '-2d^3', (-2 * pow(d, 3, p)) % p)
