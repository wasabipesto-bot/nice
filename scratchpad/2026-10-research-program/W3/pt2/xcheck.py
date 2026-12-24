#!/usr/bin/env python3
"""xcheck.py -- compares the tallies of tally.c with the referee's exact trees W3/pt-ref/rt_<b>*.txt (read only):
level totals T_i, the number of unit nodes of depth J, and the number of even nodes of depth J above each residue r0
in each class m (lines "X r0 m n" here, "C i r0 m N CH" there, m = 0 for unit residues)."""
import os
ref = {10: 'rt_10.txt', 14: 'rt_14.txt', 22: 'rt_22.txt', 26: 'rt_26_K8.txt', 34: 'rt_34_K5.txt'}
here = os.path.dirname(os.path.abspath(__file__))
tot = bad = 0
for b, fn in ref.items():
    RT, RC = {}, {}
    for line in open(os.path.join(here, '..', 'pt-ref', fn)):
        w = line.split()
        if not w:
            continue
        if w[0] == 'T':
            RT[int(w[1])] = int(w[2])
        elif w[0] == 'C':
            RC[(int(w[1]), int(w[2]), int(w[3]))] = int(w[4])
    for J in (2, 3, 4):
        T, U, X = {}, 0, {}
        for line in open(os.path.join(here, f'tally_{b}_{J}.txt')):
            w = line.split()
            if w[0] == 'T':
                T[int(w[1])] = int(w[2])
            elif w[0] == 'U':
                U += int(w[2])
            elif w[0] == 'X':
                X[(int(w[1]), int(w[2]))] = int(w[3])
        n = v = 0
        for i, t in T.items():
            n += 1
            v += RT.get(i) != t
        n += 1
        v += U != sum(c for (i, r0, m), c in RC.items() if i == J and m == 0)
        refX = {(r0, m): c for (i, r0, m), c in RC.items() if i == J and m > 0}
        for key in set(X) | set(refX):
            n += 1
            v += X.get(key, 0) != refX.get(key, 0)
        print(f"b={b} J={J}: {n} numbers compared, {v} differences")
        tot += n
        bad += v
print(f"total: {tot} numbers compared, {bad} differences")
