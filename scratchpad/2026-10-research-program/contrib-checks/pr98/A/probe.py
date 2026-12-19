import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger98 import *
for M in (12400000, 12500000):
    pr = params(9, 27, M)
    Yb = fr(pr['Y'], True)
    out = []
    for k in range(1, 65):
        D = 90 // gcd(k, 90)
        v = 2 * fr(pr['x'][k], True) * one(9, 27, k, D, pr['M'], Yb, True)
        out.append(float(v) * 1e6)
    print(M, [round(v, 2) for v in out[:12]])
