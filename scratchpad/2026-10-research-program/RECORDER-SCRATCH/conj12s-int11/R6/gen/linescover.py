#!/usr/bin/env python3
"""Builder B: the count of (survivor, r <= cap) pairs against the 22 retests (no logical weight; Lean re-checks).
Usage: linescover.py ROWS.jsonl [--lean OUT]   (--lean: also write the survivor table `survData69` as Lean)"""
import sys, json
sys.path.insert(0, __import__('os').path.dirname(__file__))
from genlines import RETESTS
rows = [json.loads(l) for l in open(sys.argv[1]) if l.strip()]
ret = {(g, d, Q, t, N, r) for (g, d, Q, t, N, r) in RETESTS}
used = set(); pairs = 0; diag = 0; par = 0; bad = []
for i, R in enumerate(rows):
    caps = {(D['L'], D['N']): D['cap'] for D in R['dirs']}
    for (L, n) in [tuple(s) for s in R['surv']]:
        cap = caps.get((L, abs(n)))
        print(i, (R['g'], R['d'], R['Q'], R['t']), 'surv', (L, n), 'cap', cap)
        if not (L == 1 and n <= -1):
            bad.append(('form', i, (L, n))); continue
        N = -n
        for r in range(1, cap + 1):
            pairs += 1
            k = (R['g'], R['d'], R['Q'], R['t'], N, r)
            if k in ret: used.add(k)
            elif R['g'] == 4 and R['Q'] in (3, 4) and R['t'] == 2 * R['Q'] and N == 1 and r <= 2: diag += 1
            elif (R['g'], R['d'], R['Q'], R['t']) == (4, 4, 4, 8): par += 1
            else: bad.append(('uncovered', i, k))
print('rows', len(rows), 'pairs', pairs, 'retests used', len(used), 'diagonal', diag, 'parity(4,4,4,8)', par)
print('retests matching no pair:', sorted(ret - used))
print('BAD:', bad)

if '--lean' in sys.argv:
    out = sys.argv[sys.argv.index('--lean') + 1]
    ents = []
    for R in rows:
        caps = {(D['L'], D['N']): D['cap'] for D in R['dirs']}
        sv = ', '.join('((%d, %d), %d)' % (L, n, caps.get((L, abs(n)), 0)) for (L, n) in [tuple(x) for x in R['surv']])
        ents.append('((%d, %d, %d, %d), [%s])' % (R['g'], R['d'], R['Q'], R['t'], sv))
    open(out, 'w').write('/-- the survivor table of the 199 generated rows (`gen/linescover.py`, from builder D\'s '
        '`gen-d/out/rows.json`) -/\ndef survData69 : List ((ℕ × ℕ × ℕ × ℕ) × List ((ℕ × ℤ) × ℕ)) :=\n  [' +
        ',\n    '.join(ents) + ']\n')
