"""T2: list slow digits (J(c) >= theta*L) and test the residue-class mechanism.
For each slow c: smallest divisor d >= 2 of m such that square low digits and cube low digits (first J positions)
lie in disjoint sets of residues mod d."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
from math import gcd
lo, hi, theta = int(sys.argv[1]), int(sys.argv[2]), float(sys.argv[3])
nslow = 0; nomech = []
for b in range(lo, hi):
    if b % 5 == 1: continue
    m = b - 1; L = -(-b // 5)
    for c in range(1, b):
        v = J(b, c, L)
        if v < theta * L: continue
        nslow += 1
        S, C = J_seq(b, c, v + 1)
        S = S[:v]; C = C[:v]
        dd = None
        for d in range(2, 65):
            if m % d: continue
            if not ({x % d for x in S} & {x % d for x in C}):
                dd = d; break
        s, t = c * c % m, c ** 3 % m
        print(f"b={b} c={c} J={v} J/L={v/L:.3f} m%8={m%8} c+? -c%m={(-c)%m} s={s} t={t} (t-m={t-m}) d={dd} "
              f"Sres={sorted({x % dd for x in S}) if dd else '-'} Cres={sorted({x % dd for x in C}) if dd else '-'}")
        if dd is None: nomech.append((b, c, v))
print('slow', nslow, 'without residue mechanism', len(nomech), nomech[:20])
