#!/usr/bin/env python3
"""N5 (ours): modules to rebuild to compile TARGETS after CHANGED changed:
(upstream closure of targets) ∩ (downstream of changed), in order, with audit seconds.
Usage: cone.py CHANGED,... TARGET,..."""
import os, re, sys
Z = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
order, imp = [], {}
for line in open(os.path.join(Z, 'n5/graph.tsv')):
    m, _, rest = line.rstrip('\n').partition('\t'); order.append(m); imp[m] = rest.split()
secs = {}
for line in open(os.path.join(Z, 'audit-lean/eventeo-logs/build.log')):
    mm = re.match(r'\S+ (\S+) exit 0 seconds (\d+)', line)
    if mm: secs[mm.group(1)] = int(mm.group(2))
changed, targets = sys.argv[1].split(','), sys.argv[2].split(',')
down = set(changed)
for m in order:
    if any(i in down for i in imp[m]): down.add(m)
up, todo = set(targets), list(targets)
while todo:
    x = todo.pop()
    for i in imp[x]:
        if i not in up: up.add(i); todo.append(i)
need = [m for m in order if m in up and m in down]
print(len(need), sum(secs[m] for m in need), 's')
print(' '.join(f'{m}:{secs[m]}' for m in need))
