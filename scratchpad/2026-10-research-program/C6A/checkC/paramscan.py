# Check for every admissible k in [lo, hi]: canonical member exists & unique, s>=2, Lemma 3.2 conditions, o>=0,
# and lengths l(n^2)+l(n^3)=b via exact head arithmetic (no floats).
import sys
sys.path.insert(0, sys.argv[4] if len(sys.argv) > 4 else '.')
from c6 import params

lo, hi = int(sys.argv[1]), int(sys.argv[2]); full = sys.argv[3] == '1'
bad = []
for k in range(lo, hi + 1):
    if k % 4 == 0:
        continue
    P = params(k, withT=False)
    if P is None:
        bad.append((k, 'no canonical')); continue
    b, p, m, s, v0, v2, v1c, cst, L, E, o = (P[x] for x in 'b p m s v0 v2 v1c cst L E o'.split())
    conds = {
        's>=2': s >= 2,
        '10(s+1+2c*)<4b': 10 * (s + 1 + 2 * cst) < 4 * b,
        '6(v0+m+1)<=5p': 6 * (v0 + m + 1) <= 5 * p,
        'v2+m<p': v2 + m < p,
        'v1c-2(m-1)>=2': v1c - 2 * (m - 1) >= 2,
        'o>=0': o >= 0,
        'v2>0': v2 > 0,
        'v0>0': v0 > 0,
        '1+v0+m<=p': 1 + v0 + m <= p,
        'H1a e2+66>=s': P['e2'] + 66 >= s,
        'e1+30>=s': P['e1'] + 30 >= s,
    }
    # length inequalities, exact: n in [c* p^2 b^{L-3}, (c*+2) p^2 b^{L-3}) per Lemma 1.2's proof
    # check: n^2 and n^3 lengths using lower bound c*p^2 b^{L-3} and upper bound (c*p^2+b^2) b^{L-3}
    lo2 = cst * p * p; hi2 = cst * p * p + b * b  # n / b^{L-3} in [lo2, hi2)
    r = k % 4
    # l(x) = number of base-b digits: x in [b^{l-1}, b^l)
    # n^2 in [lo2^2 b^{2L-6}, hi2^2 b^{2L-6}); n^3 similarly with b^{3L-9}
    def lenrange(lo_, hi_, shift):
        # returns (l_lo, l_hi) digit counts of lo_*b^shift and (hi_-1)*b^shift... use hi_ exclusive bound
        l1 = (lo_.bit_length() + k - 1) // k + shift
        l2 = ((hi_ - 1).bit_length() + k - 1) // k + shift
        return l1, l2
    a2 = lenrange(lo2 ** 2, hi2 ** 2, 2 * L - 6)
    a3 = lenrange(lo2 ** 3, hi2 ** 3, 3 * L - 9)
    conds['len2 fixed'] = a2[0] == a2[1]
    conds['len3 fixed'] = a3[0] == a3[1]
    conds['sum=b'] = a2[0] + a3[0] == b
    conds['upper N1 < b^(L-1) ok (E+2<=L-1)'] = E + 2 <= L - 1
    f = [c for c, v in conds.items() if not v]
    if f:
        bad.append((k, P['j'], f))
    elif full:
        print(k, 'j', P['j'], 'm', m, 's', s, 'V', P['V'], 'delta', P['delta'], 'J', P['J'], 'rho', P['rho'])
print('range', lo, hi, 'bad', bad)
