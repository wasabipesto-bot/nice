"""Referee A, PR 160: b*(T_d/M_d - 1) and b*(T_d/M_d - (b-4)/(b-1)) in exact arithmetic from tree output files.
usage: python3 -I ratio.py b file [file ...]   (lines "d T_d")"""
import sys
from fractions import Fraction as Fr
b = int(sys.argv[1])
T = {}
for f in sys.argv[2:]:
    for line in open(f):
        p = line.split()
        if len(p) == 2 and p[0].isdigit():
            T[int(p[0])] = int(p[1])
def ff(K, r):
    x = 1
    for i in range(r): x *= K - i
    return x
c = Fr(b - 4, b - 1)
print(f'b={b}  d  T_d  M_d  T/M  b(T/M-1)  b(T/M-(b-4)/(b-1))')
for d in sorted(T):
    if d == 0 or 2 * d > b: continue
    M = Fr(ff(b, 2 * d), b**d)
    r = Fr(T[d]) / M
    print(f'{d:3d} {T[d]:>14d} {float(M):>16.4f} {float(r):.6f} {float(b*(r-1)):+9.4f} {float(b*(r-c)):+9.4f}')
