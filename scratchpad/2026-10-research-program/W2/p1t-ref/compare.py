"""Referee: compare my rcount outputs with the report's tk outputs (exact T_k), and summarise Conjecture T
from MY counts (exact integers): any T_{i+1} > (b-2i)T_i, max ratio, min margin b(1-ratio) per level.
usage: python3 -I compare.py mine.txt theirs.txt"""
import sys
import re
from fractions import Fraction

mine = {}
for line in open(sys.argv[1]):
    if '|' not in line or line.startswith(' '):
        continue
    left = line.split('|')[0].split()
    mine[int(left[0])] = [int(x) for x in left[1:]]
theirs = {}
for line in open(sys.argv[2]):
    m = re.match(r'b=(\d+) (.*?) \|', line)
    if not m:
        continue
    theirs[int(m.group(1))] = [int(x.split('=')[1]) for x in m.group(2).split()]
dis = [b for b in mine if b in theirs and mine[b] != theirs[b][:len(mine[b])]]
print(f"bases mine={len(mine)} theirs={len(theirs)} common={len(set(mine) & set(theirs))} disagreements={dis[:5]}")
K = max(len(v) for v in mine.values())
for i in range(1, K):
    worst = None; minmarg = None; viol = []; n = 0
    for b, T in sorted(mine.items()):
        if 2 * i >= b or len(T) <= i:
            continue
        Ti, Tn = T[i - 1], T[i]
        if Tn > (b - 2 * i) * Ti:
            viol.append(b)
        if Ti == 0:
            continue
        n += 1
        r = Fraction(Tn, (b - 2 * i) * Ti)
        mg = b * (1 - r)
        if worst is None or r > worst[0]:
            worst = (r, b)
        if minmarg is None or mg < minmarg[0]:
            minmarg = (mg, b)
    print(f"i={i}: bases with T_i>0: {n}; violations {viol}; max ratio {float(worst[0]):.6f} at b={worst[1]}; "
          f"min margin {float(minmarg[0]):.4f} at b={minmarg[1]}")
