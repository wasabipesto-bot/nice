#!/usr/bin/env python3
# compare rref depth-4 tallies with the table of W3/P1T-SMALL-PRIMES.md §2.3 and with the author's E/U lines (tally_<b>_4.txt)
import re, sys
tab = {}
for line in open(sys.argv[1]):
    m = re.match(r'\| \**(\d+)\** \| (\d+) \| (\d+) \| (\d+) \| (\d+) \| (\d+) \| (\d+) \| (\d+) \| (\d+) \| (\d+) \|', line)
    if m:
        v = [int(x) for x in m.groups()]
        tab[v[0]] = v[1:]
diffs = 0; n = 0
for q, v in sorted(tab.items()):
    b = 2 * q
    T = {}; U = {}; X = {}; E = {}; F = {}
    for line in open(f"d4_{b}.txt"):
        w = line.split()
        if w[0] == 'T': T[int(w[1])] = int(w[2])
        if w[0] == 'U': U[int(w[1])] = int(w[2])
        if w[0] == 'X': X[(int(w[1]), int(w[2]))] = int(w[3])
        if w[0] == 'E' and w[1] == '4': E[(int(w[2]), int(w[3]))] = int(w[4])
        if w[0] == 'F' and w[1] == '4': F[int(w[2])] = int(w[3])
    mine = [T[1], T[2], T[3], T[4], U[4]] + [X[(4, m)] for m in range(1, 5)]
    for a, c in zip(v, mine):
        n += 1; diffs += (a != c)
    # author's letter tallies at J=4
    aE = {}; aU = {}
    for line in open(f"../pt2/tally_{b}_4.txt"):
        w = line.split()
        if w[0] == 'E' and len(w) == 4: aE[(int(w[1]), int(w[2]))] = int(w[3])
        if w[0] == 'U' and len(w) == 3: aU[int(w[1])] = int(w[2])
    eq = (aE == E) and (aU == F)
    print(q, "table" , "same" if v == mine else ("DIFF", v, mine), "E,U-by-e", "same" if eq else "DIFF")
print("numbers compared", n, "differences", diffs)
