#!/usr/bin/env python3
"""N13 (ours): recompile set and seconds per leg (its modules and everything downstream), and which
pairs of legs are independent (no module of one in the downstream cone of the other).
Usage (on the builder, in ~/research/nice1-fam): python3 -I legs.py . PORTLOG AUDITLOG < legs.in"""
import os, re, sys
root, portlog, auditlog = sys.argv[1:4]
order = [l.strip() for l in open(os.path.join(root, 'order.txt')) if l.strip()]
rev = {m: [] for m in order}
for l in open(os.path.join(root, 'graph.tsv')):
    p = l.rstrip('\n').split('\t')
    for x in (p[1].split() if len(p) > 1 else []):
        rev[x].append(p[0])
secs = {}
for log in (auditlog, portlog):
    for l in open(log, errors='replace'):
        mm = re.search(r'(\S+) exit 0 seconds (\d+)', l)
        if mm and mm.group(1) in rev:
            secs[mm.group(1)] = int(mm.group(2))
def cone(ms):
    seen, todo = set(), list(ms)
    while todo:
        x = todo.pop()
        if x not in seen:
            seen.add(x); todo.extend(rev[x])
    return seen
legs = {}
for line in sys.stdin:
    line = line.strip()
    if line and not line.startswith('#'):
        k, _, v = line.partition(':'); legs[k.strip()] = v.split()
print('leg\tedited\trecompile modules\tseconds')
C = {}
for k, ms in legs.items():
    bad = [m for m in ms if m not in rev]
    assert not bad, bad
    C[k] = cone(ms)
    print(f'{k}\t{len(ms)}\t{len(C[k])}\t{sum(secs.get(x, 0) for x in C[k])}')
ks = list(legs)
print('independent pairs (neither edits a module in the other\'s cone, no shared module):')
out = []
for i, a in enumerate(ks):
    for b in ks[i + 1:]:
        if not (set(legs[a]) & C[b]) and not (set(legs[b]) & C[a]):
            out.append(a + '|' + b)
print(' '.join(out))
