# Reader B-M4: end-passing mixed G3-F pairs (K(a) + J(c) >= L, either order), b mod 5 != 1, own J/K.
import sys
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/readB-M4")
from lemmas import G3_digits, F_digits, JK
from census import ceil_div
lo, hi = int(sys.argv[1]), int(sys.argv[2])
tot = 0; bases = set(); nb = 0
for m in range(12, hi + 1, 12):
    if m < lo or m % 9 == 0 or (m + 1) % 5 == 1: continue
    nb += 1
    G = [x for x, _, _ in G3_digits(m)]; F = [x for x, _, _ in F_digits(m)]
    if not G or not F: continue
    L = ceil_div(m + 1, 5)
    jk = {x: JK(x, m) for x in G + F}
    for a in G + F:
        for c in (F if a in G else G):
            if jk[a][1] + jk[c][0] >= L:
                tot += 1; bases.add(m + 1)
print("bases scanned", nb, "end-passing mixed pairs", tot, "in bases", sorted(bases))
