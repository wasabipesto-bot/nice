"""Exact deviation max_d |P(d_mu(n^3) = d) - 1/b| over n uniform mod b^(mu+1) (digit mu of n^3 depends only on n mod b^(mu+1)).
Referee of Q12, independent code."""
from fractions import Fraction as Fr
import sys
def dev(b, mu):
    Mm = b ** (mu + 1); cnt = [0] * b
    for n in range(Mm):
        cnt[(pow(n, 3, Mm) // b ** mu) % b] += 1
    return max(abs(Fr(c, Mm) - Fr(1, b)) for c in cnt)
for b, top in ((3, 9), (5, 5), (7, 4)):
    for mu in range(1, top + 1):
        d = dev(b, mu)
        claim = ''
        if b == 3:
            r = mu % 3
            c = Fr(1, 3 ** ((mu + 2) // 3)) if r == 1 else (Fr(2, 3 ** ((mu + 4) // 3)) if r == 2 else Fr(0))
            claim = ' claim %s %s' % (c, 'EQUAL' if c == d else 'DIFFERENT')
        print('b=%d mu=%d dev=%s = %.6f%s' % (b, mu, d, float(d), claim))
