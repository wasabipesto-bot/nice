# R1 ordered pairs satisfying restriction (6) (intercepts in (0.95, 3.75), pairwise distance mod 4 > 0.72); check R7.
import sys
from fractions import Fraction as Fr
sys.path.insert(0, sys.argv[1])
from rb import *
def d4(x, y):
    z = (x - y) % 4; return min(z, 4 - z)
found = []; bad = 0
for P in range(int(sys.argv[2]) | 1, int(sys.argv[3]), 2):
    if P % 3 != 1 or not is_prime(P): continue
    M = 2*P; m = 4*M
    om = [f[0] for f in family(M) if f[3] % 2 == 1 and f[0] != m - 2]
    for x in om:
        for a, c in ((m - 2, x), (x, m - 2)):
            As, Bs, Cs = Fr(a*a, m), Fr(2*a*c, m), Fr(c*c, m)
            ic = {'bot': -Cs % 4, 'nbot': (Cs - Bs) % 4, 'ntop': (Bs - As) % 4, 'top': As % 4}
            three = [ic[k] for k in (('bot', 'nbot', 'ntop') if a == m - 2 else ('nbot', 'ntop', 'top'))]
            if all(Fr(95, 100) < d < Fr(375, 100) for d in three) and all(d4(three[i], three[j]) > Fr(72, 100) for i in range(3) for j in range(i)):
                xs = sorted(three)
                ok = 1.2199 < xs[0] < 1.9467 and 2.4849 < xs[1] < 3.03
                bad += not ok
                found.append((P, 'a=m-2' if a == m - 2 else 'c=m-2', [round(float(d), 3) for d in xs]))
for f in found: print(*f)
print('found', len(found), 'R7 violations', bad)
