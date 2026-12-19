# Referee A, PR 102: the tightest lines as intervals, and the cutoff M at which each would fail.
import sys
from fractions import Fraction as Fr
from math import gcd
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ledger as Lg

def second_dn(g, d, Q, t, prm, L, N, r):
    """same expression as ledger.second with every cost rounded DOWN and tails dropped (upper end of the margin)"""
    bd = Lg.budget(g, d, Q, t, prm, False)
    w, h, p, c, x, y, s, ep = bd['w'], bd['h'], bd['p'], bd['c'], bd['x'], bd['y'], bd['s'], bd['ep']
    base = bd['parts'][0]
    sh = s/2
    shI = Lg.cdiv(sh.numerator*Lg.SC, sh.denominator)
    def one(wt, a):
        z = ep*r*a; tot = 0
        for j in range(1, Lg.NIDX+1):
            v = Lg.sqI(Fr(z*j, Lg.M), False) - shI
            if v > 0: tot += wt[j]*v
        return 2*Fr(tot, Lg.SC*Lg.SC)
    cost = base + one(x, L)*(p + bd['V1']) + one(y, N)*(w + bd['U1'])
    ab = 2*sum(Lg.F(x[k*N])*Lg.F(y[k*L])*Lg.sqrt_dn(Fr(gcd(k, r), r)) for k in range(1, 65))
    proj = w - (1 - p)*Lg.cdiv(((w + h)*N).numerator, ((w + h)*N).denominator)/Fr(N)
    return max(w*p - ab, proj) - cost

AG = {(3,1,9):(930,4900,800),(4,3,6):(830,5100,400),(4,4,8):(830,5100,1200),(4,6,12):(830,8900,300)}
job = sys.argv[1]
if job == 'interval':
    lo, _ = Lg.second(4, 4, 3, 6, AG[4, 3, 6], 1, 1, 3)
    hi = second_dn(4, 4, 3, 6, AG[4, 3, 6], 1, 1, 3)
    print('second (4,4,3,6) r=3 margin in [%s, %s]' % (Lg.dec(lo), Lg.dec(hi, False)))
    lo, _ = Lg.second(4, 8, 3, 6, AG[4, 3, 6], 1, 1, 3)
    hi = second_dn(4, 8, 3, 6, AG[4, 3, 6], 1, 1, 3)
    print('second (4,8,3,6) r=3 margin in [%s, %s]' % (Lg.dec(lo), Lg.dec(hi, False)))
    lo, _ = Lg.second(4, 8, 4, 8, AG[4, 4, 8], 1, 1, 3)
    hi = second_dn(4, 8, 4, 8, AG[4, 4, 8], 1, 1, 3)
    print('second (4,8,4,8) r=3 margin in [%s, %s]' % (Lg.dec(lo), Lg.dec(hi, False)))
elif job == 'cutoff':
    # where the three tightest lines fail when the lower bound M on m is lowered
    for Mv in [15_000_000, 14_000_000, 12_000_000, 10_000_000, 8_000_000, 6_000_000]:
        Lg.M = Mv
        try:
            a, _ = Lg.second(4, 4, 3, 6, AG[4, 3, 6], 1, 1, 3)
        except Exception as ex:
            a = 'err %r' % ex
        b = Lg.budget(3, 3, 2, 3, (750, 2000, 900), True)
        c = Lg.budget(4, 4, 1, 8, (650, 2500, 1125), True)
        print(Mv, 'second(4,4,3,6,r=3)', a if isinstance(a, str) else Lg.dec(a),
              'mu(3,3,2,3)', Lg.dec(b['mu']), all(b['conds']), 'mu(4,4,1,8)', Lg.dec(c['mu']), all(c['conds']), flush=True)
