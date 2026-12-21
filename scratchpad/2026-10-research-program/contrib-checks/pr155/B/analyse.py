#!/usr/bin/env python3
"""Summaries of out*.jsonl (PR 155 referee B)."""
import json, glob, math, sys
R = []
for f in sorted(glob.glob('out*.jsonl')):
    R += [json.loads(l) for l in open(f)]
ok = [r for r in R if r['agree'] and r['dup'] == 0 and r['n_missing'] == 0 and r['n_extra'] == 0]
print('instances', len(R), 'agree', len(ok), 'pairs', sum(r['pairs'] for r in R), 'answers', sum(r['Z'] for r in R))
print('bases', sorted({r['b'] for r in R}))
print('nonempty with w>=1:', sum(r['Z'] > 0 and r['w'] >= 1 for r in R), ' w>=2:', sum(r['Z'] > 0 and r['w'] >= 2 for r in R),
      ' w=3:', sum(r['Z'] > 0 and r['w'] >= 3 for r in R), ' odd L:', sum(r['Z'] > 0 and r['L'] % 2 for r in R),
      ' empty outputs:', sum(r['Z'] == 0 for r in R))
print('table-row instances (w>=1) row1:', sum(r['row1'] and r['w'] >= 1 for r in R), 'row2:', sum(r['row2'] and r['w'] >= 1 for r in R))
print('dense:', sum(r['dense'] for r in R), 'sparse:', sum(not r['dense'] for r in R))
bad = [r for r in R if r not in ok]
for r in bad: print('MISMATCH', r)
print()
print('kind    b  (o,w)   |X|   |Y| dense      Z   work/|X||Y|  work/M^2  work/Z  |Xkept|  core/|X||Y|  log_M(work)')
for r in R:
    if r['pairs'] < 20000 or r['w'] < 1: continue
    xk = max(1, r['records_nominal'] // max(1, r['T']))
    print('%-10s %2d (%d,%d) %6d %5d %5s %6d %8.2f %9.4f %8.1f %6d %8.3f %6.3f' % (
        r['spec']['kind'], r['b'], r['o'], r['w'], r['nX'], r['nY'], r['dense'], r['Z'], r['work'] / r['pairs'],
        r['work'] / r['M']**2, r['work'] / max(1, r['Z']), xk,
        r['core_units'] / r['pairs'], math.log(r['work']) / math.log(r['M'])))
