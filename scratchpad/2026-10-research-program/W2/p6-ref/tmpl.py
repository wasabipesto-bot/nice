# Independent check of the template-coverage claim (P6 report section 5.3). Usage: python3 -I tmpl.py D cmax
import sys, itertools
sys.path.insert(0, __import__('os').path.dirname(__file__))
from ref import Echelon

def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                out[i + j] += x * y
    return out

D = int(sys.argv[1]); cmax = int(sys.argv[2])
groups = {}
for co in itertools.product(range(cmax + 1), repeat=D + 1):
    if co[0] == 0 or co[-1] == 0: continue  # shifts and lower degree are counted at their own length
    sq = mul(co, co); cu = mul(sq, co)
    key = (tuple(sorted(c for c in co if c)), tuple(sorted(c for c in sq if c)))
    groups.setdefault(key, []).append(tuple(sorted(c for c in cu if c)))
# NB lower-degree polynomials are included by running smaller D too; here we add all degrees <= D
for d in range(0, D):
    for co in itertools.product(range(cmax + 1), repeat=d + 1):
        if co[0] == 0 or co[-1] == 0: continue
        sq = mul(co, co); cu = mul(sq, co)
        key = (tuple(sorted(c for c in co if c)), tuple(sorted(c for c in sq if c)))
        groups.setdefault(key, []).append(tuple(sorted(c for c in cu if c)))
L = max(max(c) for g in groups.values() for c in g)
E = Echelon(L)  # coordinate i <-> label L - i (high labels first); label 0 dropped (fixed by sum 0)
nv = 0
for g in groups.values():
    cubes = list(set(g))
    for c in cubes[1:]:
        v = [0] * L
        for x in c: v[L - x] += 1
        for x in cubes[0]: v[L - x] -= 1
        if any(v):
            nv += 1; E.insert(v)
unit = sorted(L - c for c in E.piv if abs(E.piv[c][c]) == 1)
nonunit = sorted(L - c for c in E.piv if abs(E.piv[c][c]) != 1)
B = 8
while B + 1 in unit: B += 1
print('D', D, 'cmax', cmax, 'max label', L, 'vectors', nv, 'rank', E.rank())
print('unit pivots in [9, B] up to B =', B if B >= 9 else None)
print('labels <= 20 with no pivot:', [t for t in range(1, 21) if t not in unit and t not in nonunit])
print('labels with non-unit pivot <= 200:', [t for t in nonunit if t <= 200])
print('labels = 2 mod 3 with any pivot (cmax=1 check):', [t for t in unit + nonunit if t % 3 == 2][:20])
