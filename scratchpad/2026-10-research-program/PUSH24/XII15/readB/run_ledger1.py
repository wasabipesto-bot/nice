import sys
sys.path.insert(0, '.')
from ledgerB import *

print('NT', NT)
# line 1: pass 1, g = 1, m = 2e17
l, r, B0, B1, Lm = pass1(2e17, 1)
print('L1 g=1 m=2e17: lhs %.5e rhs %.5e B0 %.4f B1 %.4f Lambda- %.6f margin %.3f' % (l, r, B0, B1, Lm, l / r - 1))
lm = least_m(lambda m: (lambda t: t[0] > t[1])(pass1(m, 1)), 1e15, 1e19)
print('L1 g=1 least m %.4e' % lm)
for g in range(2, 11):
    l, r, B0, B1, Lm = pass1(1e16, g)
    lm = least_m(lambda m: (lambda t: t[0] > t[1])(pass1(m, g)), 1e10, 1e19)
    print('L1 g=%d m=1e16: lhs %.5e rhs %.5e B1 %.4f margin %.3f least m %.4e' % (g, l, r, B1, l / r - 1, lm))
# line 7, line 6
for (g, Q, u) in [(3, 4, 3), (2, 5, 2), (9, 4, 3), (4, 4, 4), (2, 4, 4), (2, 3, 6), (9, 3, 6), (3, 3, 6)]:
    res = pass2(1e16, g, Q, u)
    pim, rhs, S, tb, B0, B1 = res
    lm = least_m(lambda m: (lambda t: t[0] > t[1])(pass2(m, g, Q, u)), 1e10, 1e20)
    print('L2 g=%d Q=%d u=%d m=1e16: pi- %.5e rhs %.5e S %.6f tbar %.6f B0 %.3f B1 %.3f least m %.4e' % (g, Q, u, pim, rhs, S, tb, B0, B1, lm))
