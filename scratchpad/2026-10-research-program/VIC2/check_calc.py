"""Validate the gap-string calculus against big integers for n = H*b^E + rep(E) + t (E = L-1).
For each gap: predicted digit at position e_{k+1}-1-rho is floor(b*x_rho/p^j), x_rho = xi*b^rho mod p^j.
Reports mismatches (outside windows of width w) and the parabola parameters.
usage: check_calc.py k H t"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *

k, H, t = map(int, sys.argv[1:4])
b = 1 << k; L = L_of(b); p = b - 1; E = L - 1
p2, p3 = p * p, p ** 3
n = H * b ** E + (b ** E - 1) // p + t
a = H * p + 1; beta = p * t - 1
assert n * p == a * b ** E + beta
sq = digits(n * n, k)[::-1]; cu = digits(n ** 3, k)[::-1]
gaps = {  # name: (list, lower site, upper site, xi, modulus)
    's0': (sq, 0, E, (a * a * pow(b, E, p2) + 2 * a * beta) % p2, p2),
    's1': (sq, E, 2 * E, a * a % p2, p2),
    'c0': (cu, 0, E, (a ** 3 * pow(b, 2 * E, p3) + 3 * a * a * beta * pow(b, E, p3) + 3 * a * beta * beta) % p3, p3),
    'c1': (cu, E, 2 * E, (a ** 3 * pow(b, E, p3) + 3 * a * a * beta) % p3, p3),
    'c2': (cu, 2 * E, 3 * E, a ** 3 % p3, p3),
}
for name, (lst, s0, s1, xi, M) in gaps.items():
    x = xi; mism = []; firstok = None
    for rho in range(s1 - s0):
        pos = s1 - 1 - rho
        pred = b * x // M
        if pos < len(lst) and lst[pos] != pred:
            mism.append(rho)
        x = x * b % M
    print(f"{name}: xi mod p = {xi % p}, xi1 = {(xi // p) % p}, len = {s1 - s0}, mismatches at rho = {mism[:5]}{'...' if len(mism) > 5 else ''} (count {len(mism)}; last {mism[-1] if mism else None})")
