"""For n = H*b^E + rep(E) + t: compare top-base-p-digit (x2) sets with actual digit sets of the cube gaps.
usage: x2check.py k H t"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, H, t = map(int, sys.argv[1:4])
b = 1 << k; L = L_of(b); p = b - 1; E = L - 1; p3 = p ** 3
a = H * p + 1; beta = p * t - 1
xis = {'c0': (a**3 * pow(b, 2*E, p3) + 3*a*a*beta*pow(b, E, p3) + 3*a*beta*beta) % p3,
       'c1': (a**3 * pow(b, E, p3) + 3*a*a*beta) % p3, 'c2': a**3 % p3}
g = E - 8
X2 = {}; DG = {}
for nm, xi in xis.items():
    x = xi; s2 = []; sd = []
    for r in range(g):
        s2.append(x // (p * p)); sd.append(b * x // p3); x = x * b % p3
    X2[nm] = s2; DG[nm] = sd
    print(nm, 'x2 distinct', len(set(s2)), 'digit distinct', len(set(sd)), 'of', g)
for A, B in [('c0','c1'), ('c0','c2'), ('c1','c2')]:
    print(A, B, 'x2 overlap', len(set(X2[A]) & set(X2[B])), 'digit overlap', len(set(DG[A]) & set(DG[B])))
