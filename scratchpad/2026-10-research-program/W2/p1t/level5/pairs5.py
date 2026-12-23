# pairs5.py (W2/P1T level 5): every theta-pair sum of Theorem F at i = 5 as an affine function a*q + c
# (evaluated exactly from oddtable.F at two values of q), per type and class (w, y).
import sys
sys.path.insert(0, '.')
from oddtable import pairs
i = 5
for typ in ['plain', 'special'] + list(range(2, 2*i)):
    row = []
    for k, (cls, _) in enumerate(pairs(i, typ, 10**6)):
        f1 = pairs(i, typ, 10**6)[k][1]; f2 = pairs(i, typ, 10**6 + 1)[k][1]
        a = f2 - f1; c = f1 - a * 10**6
        row.append(f"{cls}:{a}q{'+' if c >= 0 else ''}{c}")
    print(f"type {typ}: " + "  ".join(row))
