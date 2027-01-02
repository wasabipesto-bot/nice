"""T5: the count of distinct maximizing cuts in the notes' largest cases, with waves at 60 digits and with waves
from a double-precision phase; where the argmax differs, the gap between the two candidate values."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import pi, floor, cos, sin
from lib348 import waves, prefix


def fl_waves(b, B, A, h, q, n):
    m = b * B
    out = []
    for j in range(n):
        row = []
        for r in range(b):
            t = h * m * ((b * (A + j) + r) / m) ** q
            t -= floor(t)
            row.append(complex(cos(2 * pi * t), sin(2 * pi * t)))
        out.append(row)
    return out


def argmax_all(p):
    best = (-1.0, -1, -1)
    vals = {}
    for v in range(len(p)):
        for u in range(v + 1):
            d = abs(p[v] - p[u])
            vals[(u, v)] = d
            if (d, u, v) > best:
                best = (d, u, v)
    return best, vals


b, B, L = 35, 1225, 4
A = (B + 7) // 8
n = B - A
for q in (F(3, 2), F(2, 3)):
    for h in (-2, 2):
        yd = waves(b, B, A, h, q, n)
        yf = fl_waves(b, B, A, h, float(q), n)
        for name, w in (('full', [1] * b), ('i^r', [1j**r for r in range(b)])):
            cd, cf, diff, gap = set(), set(), 0, 0.0
            for j in range(n):
                bd, vd = argmax_all(prefix([w[r] * yd[j][r] for r in range(b)]))
                bf, _ = argmax_all(prefix([w[r] * yf[j][r] for r in range(b)]))
                cd.add(bd[1:])
                cf.add(bf[1:])
                if bd[1:] != bf[1:]:
                    diff += 1
                    gap = max(gap, abs(vd[bd[1:]] - vd[bf[1:]]))
            print(f"q={q} h={h} {name}: distinct argmax cuts 60-digit {len(cd)}, double-phase {len(cf)}; "
                  f"parents whose argmax differs {diff}; largest value gap there {gap:.2e}")
            sys.stdout.flush()
