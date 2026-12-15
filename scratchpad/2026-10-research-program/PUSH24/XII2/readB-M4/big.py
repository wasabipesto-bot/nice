# Reader B-M4: true J, K of G3 and F digits vs MixGF bounds at bases where G3's bound comes from T3 / Q3 / G3W(c).
import sys
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/readB-M4")
from fractions import Fraction as Fr
from census import g3_run, factor
from lemmas import G3_digits, F_digits, JK
want = sys.argv[1]; lo, hi = int(sys.argv[2]), int(sys.argv[3]); cap = int(sys.argv[4])
done = 0
for m in range(lo - lo % 12 + 12, hi + 1, 12):
    if m % 9 == 0: continue
    gb, lem = g3_run(m)
    if not lem.startswith(want): continue
    G = G3_digits(m)
    if not G: continue
    worst = 0.0
    for (x, t, P) in G:
        J, K, Jc = JK(x, m)
        worst = max(worst, J / float(gb), K / float(gb + 6))
        if J > gb or K > gb + 6: print("VIOLATION", m, x, J, K, float(gb))
    fb = Fr(m // 4, 6) + 24; fw = 0.0
    for (x, t, p) in F_digits(m):
        J, K, Jc = JK(x, m)
        fw = max(fw, J / float(fb), K / float(fb + 6))
        if J > fb or K > fb + 6: print("F VIOLATION", m, x, J, K, float(fb))
    print(m, factor(m // 3), lem, "#G3", len(G), "G3 worst", round(worst, 3), "F worst", round(fw, 3))
    done += 1
    if done >= cap: break
