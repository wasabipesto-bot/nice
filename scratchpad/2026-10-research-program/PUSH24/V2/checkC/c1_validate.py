"""C1: validate (a) omega closed form for prime p (Lemma 2.4 f / 2.5), IC values against referees,
(b) the compressed bulk evaluation against a column-by-column evaluation from explicit strings."""
import sys, time
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from cc import *

t = time.time()
for b in (20, 24):
    D = design(b)
    p = D['p']
    for kp in (1, 2):
        for dl in range(1, p):
            a = (3 * kp * dl) % p
            w = omega(b, kp, dl)
            exp = [Fr(1, p)] * b
            exp[p - a] = Fr(0)
            assert w == exp, (b, kp, dl)
    print(b, 'omega closed form OK; IC', D['IC'], 'min marginal*(p-1)=%.4f' % float(D['minmarg'] * (p - 1)),
          'iota=%.2f' % float(D['iota']))
for b in (26, 39):
    D = design(b)
    print(b, 'IC', D['IC'], 'min marginal*(p-1)=%.4f' % float(D['minmarg'] * (D['p'] - 1)), 'iota=%.2f' % float(D['iota']))

for b, M0s in ((20, (1, 2, 4, 5)), (26, (1, 3)), (39, (1,))):
    D = design(b)
    for M0 in M0s:
        F1, z1, _, m = known_part(D, M0)
        F2, z2, _ = known_part_direct(D, M0)
        ok = F1.c == F2.c and F1.sl == F2.sl and z1 == z2
        print('b=%d M0=%d m=%d compressed == direct: %s  zero-delta counts per state %s' % (b, M0, m, ok, z1))
        assert ok
print('C1 done %.1fs' % (time.time() - t))
