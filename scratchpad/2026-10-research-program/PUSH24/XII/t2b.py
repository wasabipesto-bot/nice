"""T2b: slow digits at sampled large bases; theta given.  Prints each slow c with the structural data."""
import sys, os, random; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
from math import gcd
bases = [int(x) for x in sys.argv[2:]]; theta = float(sys.argv[1])
for b in bases:
    if b % 5 == 1: continue
    m = b - 1; L = -(-b // 5)
    out = []
    for c in range(1, b):
        v = J(b, c, L)
        if v >= theta * L:
            S, C = J_seq(b, c, v + 1); S = S[:v]; C = C[:v]
            dd = None
            for d in range(2, 200):
                if m % d == 0 and not ({x % d for x in S} & {x % d for x in C}):
                    dd = d; break
            out.append((c, v, dd))
    print(f"b={b} m={m} fac m%8={m%8} L={L} slow:", ' '.join(f"c={c}(m-{m-c},J/L={v/L:.3f},c^3%m={pow(c,3,m)},d={dd})" for c, v, dd in out), flush=True)
