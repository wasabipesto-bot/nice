"""Referee tl2q-ref: T_k/M_k at b = 26 from the record's tree (W3/pt2/tree_26.txt, column 5 summed by depth),
and the product-bound factor T_1 P_k / M_k (exact rationals)."""
import sys
from fractions import Fraction as F
b = 26
T = {}
for line in open(sys.argv[1]):
    p = line.split()
    if p and p[0] == 'T':
        T[int(p[1])] = T.get(int(p[1]), 0) + int(p[4])
        T[int(p[1]) + 1] = T.get(int(p[1]) + 1, 0)
# children column gives T_{i+1}
for line in open(sys.argv[1]):
    p = line.split()
    if p and p[0] == 'T' and int(p[1]) == 12:
        T[13] += int(p[5])
def M(k):
    n = 1
    for i in range(2 * k): n *= (b - i)
    return F(n, b ** k)
for k in sorted(T):
    if T[k] == 0: continue
    P = b - 4
    for i in range(1, k): P *= (b - 2 * i)
    print(k, T[k], f"{float(M(k)):.2f}", f"{float(T[k] / M(k)):.5f}", f"T1Pk/M={float(P / M(k)):.4g}", f"b*|T/M-(b-4)/(b-1)|={float(b * abs(T[k] / M(k) - F(b - 4, b - 1))):.3f}")
