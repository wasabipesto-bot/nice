#!/usr/bin/env python3
"""XII-16 test W4: the end bound of Proposition 7 (Law B') against EXACT ends on real bases.
Input: the digit records of XII15/exp2 (json lines with b, m, x, J, K, cls = [g, Q, |tau|]; J or K may be null).
For each record: the proven bound  B = min over r in {1, 2, 3} and the divisors D < m of wall_bound(m, rQ, r tau,
r zeta, D)  (PROOF.md Proposition 7 with the rules of Proposition 6; integral walls, half-integral walls, both), and
the check  J <= B  and  K <= B + 6.  Reported: violations (must be 0), records without any wall, and the largest
end/bound by class and shape.
usage: w4_ends.py OUT FILE [FILE ...]   (FILE .jsonl or .jsonl.gz)"""
import sys, json, gzip
from collections import defaultdict
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from wl import *

out = open(sys.argv[1], 'w')
viol = []
tot = 0
nob = 0
tight = defaultdict(lambda: [0, 0.0, None])
cnt_kind = defaultdict(int)
for path in sys.argv[2:]:
    op = gzip.open if path.endswith('.gz') else open
    with op(path, 'rt') as fh:
        for ln in fh:
            r = json.loads(ln)
            m, x = r['m'], r['x']
            g, Q, at = r['cls']
            if Q > 13:
                continue
            tot += 1
            lb = law_Bp(m, x, Q, rs=(1, 2, 3))
            shape = r.get('cat') or r.get('s_sh') or ''
            if 's_G' in r and r.get('s_sh') == 'G*P':
                shape = '%d*P' % r['s_G']
            if lb is None:
                nob += 1
                continue
            bd, desc = lb
            cnt_kind[desc[0]] += 1
            for side, add in (('J', 0), ('K', 6)):
                e = r.get(side)
                if e is None:
                    continue
                if e > bd + add:
                    viol.append((m, x, side, e, float(bd), desc))
                k = ((g, Q, at), shape)
                rat = e / float(bd + add)
                T = tight[k]
                T[0] += 1
                if rat > T[1]:
                    T[1] = rat
                    T[2] = (m, x, side, e, float(bd), desc)
print("records:", tot, " without any wall:", nob, " VIOLATIONS:", len(viol), file=out)
print("bound from walls of kind (I integral, H half-integral, IH both):", dict(cnt_kind), file=out)
for v in viol[:50]:
    print("VIOLATION", v, file=out)
print("\nlargest end/bound by (class, shape): count, ratio, example (m, x, side, end, bound, (kind, q, D, Gamma, lambda))",
      file=out)
for k in sorted(tight, key=lambda k: -tight[k][1]):
    if tight[k][1] >= 0.5:
        print(k, tight[k][0], "%.4f" % tight[k][1], tight[k][2], file=out)
out.close()
