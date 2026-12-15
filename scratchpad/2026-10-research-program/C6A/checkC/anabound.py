# Theorem 7.1 bound evaluated exactly per k (canonical member): 5p/6 - 45b/m - 342s - 162m^2 - 279m - 438 >= 3b/4 ?
# and the separation condition 2 eta* + 2 < U = p/180.
import sys
sys.path.insert(0, sys.argv[1])
from fractions import Fraction as Fr
from c6 import params
lo, hi = int(sys.argv[2]), int(sys.argv[3]); bad = []
for k in range(lo, hi + 1):
    if k % 4 == 0: continue
    P = params(k, withT=False); p, m, s = P['p'], P['m'], P['s']; b = p + 1
    eta = 3 * m * m + 5 * s + 5 * m + 7
    Lb = Fr(5 * p, 6) - Fr(45 * b, m) - 342 * s - 162 * m * m - 279 * m - 438
    sep = 2 * eta + 2 < Fr(p, 180)
    if k <= 45 or k == 61: print(k, float(Lb / b), 'sep', sep)
    if not (4 * Lb >= 3 * b and sep): bad.append(k)
print('bad', bad)
