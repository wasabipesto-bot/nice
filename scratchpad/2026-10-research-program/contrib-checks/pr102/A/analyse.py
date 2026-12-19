import ast
from fractions import Fraction as Fr
rows = [ast.literal_eval(l) for f in ('L1.out', 'L2.out') for l in open(f)]
print('rows', len(rows), 'distinct', len({r['row'] for r in rows}))
bad = [r['row'] for r in rows if not (r['conds'] and Fr(r['mu_lo']) > 0 and r.get('outside_ok'))]
print('rows failing a side condition, mu<=0 or the outside-box line bound:', bad)
least = {}; allm = []
for r in rows:
    g, d, Q, t = r['row'][:4]
    ms = [(Fr(r['mu_lo']), 'mu', r['row'], Fr(r['mu_hi']))]
    for k, v in r['second'].items():
        if len(k) == 3 and isinstance(k[2], int):
            ms.append((Fr(v[0]), 'second r=%d' % k[2], r['row'], None))
    allm += ms
    least.setdefault((g, d), []).extend(m for m in ms if m[0] > 0)
for k, v in least.items():
    mn = min(v, key=lambda z: z[0])
    print(k, 'least positive margin (lower bound)', float(mn[0]), mn[1], mn[2][:4])
print('twelve smallest margins (lower bound, kind, row, mu upper end):')
for m in sorted(allm, key=lambda z: z[0])[:12]:
    print(' ', float(m[0]), m[1], m[2], None if m[3] is None else float(m[3]))
print('rows with remaining directions after the polynomial test (cap r0), and second-test margins:')
for r in rows:
    if r['remain']:
        print(' ', r['row'][:4], r['remain'], {k: (v if isinstance(v, bool) else v[0]) for k, v in r['second'].items()})
print('least window margin (1-p-c minus lhs of (3)):', float(min(Fr(r['wmargin']) for r in rows)))
print('least outside-box margin (mu minus 10/(3 pi^3 min(h,c) 33^2)):', float(min(Fr(r['outside_margin']) for r in rows)))
