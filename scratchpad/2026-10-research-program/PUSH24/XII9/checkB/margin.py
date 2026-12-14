import sys, os; sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tablesB as T
from math import sqrt
# largest S below threshold among allowed classes (margin against rounding)
thr9, thr1, L9, L1 = T.run(10**6, B=20.0)
_, _, A9, A1 = T.run(10**6, B=20.0)
import math
def allS(M0, B=20.0):
    # recompute with threshold -inf by monkeypatching Ebar
    old = T.Ebar
    T.Ebar = lambda m, d: 10.0
    r = T.run(M0, B)
    T.Ebar = old
    return r
_, _, U9, U1 = allS(10**6)
l9 = set((q, t) for q, t, s in L9); l1 = set((q, t) for q, t, s in L1)
print('thr9 %.6f  largest unlisted S9 %s' % (thr9, max((s, q, t) for q, t, s in U9 if (q, t) not in l9)))
print('thr1 %.6f  largest unlisted S1 %s' % (thr1, max((s, q, t) for q, t, s in U1 if (q, t) not in l1)))
# the remark after Theorem W: q <= 7, |tau| >= 1, M = 10^6, G = 9
M = 10**6; m = 9 * M
for q, tau in ((1, 1), (3, 1), (5, 1), (7, 1), (7, 2), (5, 2)):
    K = M / 2 + 7 + 54 * q + sqrt(18 * q * M / tau)
    print('q=%d |tau|=%d: K bound %.1f = %.5f m  (0.0565 m = %.1f)' % (q, tau, K, K / m, 0.0565 * m))
