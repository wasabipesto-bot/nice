"""Referee: summarise class tallies of rcount (b = 2Q): any class with positive excess; residual set R_i of Theorem C
(i odd >= 3: m >= (i-1)/2; i even >= 6: m = i/2 - 1) with N, excess, margin b(1 - S/((b-2i)N)); unit min loss >= 2i.
usage: python3 -I clsum.py file"""
import sys, re
from fractions import Fraction
for line in open(sys.argv[1]):
    if not line.startswith('  cls'):
        if '|' in line: print(line.rstrip())
        continue
    b = int(re.search(r'b=(\d+)', line).group(1)); i = int(re.search(r' i=(\d+)', line).group(1))
    parts = line.split('|')
    u = re.search(r'unit N=(\d+) S=(\d+) exc=(-?\d+) minL=(-?\d+)', parts[0])
    pos = []
    if int(u.group(3)) > 0: pos.append('unit')
    minL = int(u.group(4))
    cl = {}
    for p in parts[1:]:
        m = re.search(r'm=(\d+) N=(\d+) S=(\d+) exc=(-?\d+)', p)
        cl[int(m.group(1))] = (int(m.group(2)), int(m.group(3)))
        if int(m.group(4)) > 0: pos.append(f'm={m.group(1)}')
    if i % 2 == 1 and i >= 3: R = [m for m in cl if 2 * m >= i - 1]
    elif i % 2 == 0 and i >= 6: R = [i // 2 - 1]
    else: R = []
    s = f"b={b} i={i}: positive-excess classes={pos or 'none'} unit-minL={minL} (2i={2*i}, ok={minL >= 2*i})"
    if R:
        N = sum(cl[m][0] for m in R); S = sum(cl[m][1] for m in R)
        if N:
            mg = b * (1 - Fraction(S, (b - 2 * i) * N))
            s += f" | R_{i}: N={N} excess={S - (b - 2*i)*N} margin={float(mg):.3f}"
    print(s)
