#!/usr/bin/env python3
"""N13 (ours): census of the family's uses in the working tree, cones and compile times.

Usage (on the builder, inside ~/research/nice1-fam): python3 -I census.py . PORTLOG AUDITLOG
Reads tree/*.lean, graph.tsv, order.txt; prints tables only (names and counts, no source text).
"""
import os, re, sys
root, portlog, auditlog = sys.argv[1], sys.argv[2], sys.argv[3]
order = [l.strip() for l in open(os.path.join(root, 'order.txt')) if l.strip()]
pos = {m: i + 1 for i, m in enumerate(order)}
imp = {}
for l in open(os.path.join(root, 'graph.tsv')):
    p = l.rstrip('\n').split('\t')
    imp[p[0]] = p[1].split() if len(p) > 1 else []
rev = {m: [] for m in order}
for m, xs in imp.items():
    for x in xs:
        rev[x].append(m)
secs = {}
for log in (auditlog, portlog):  # the port's times override the audit's
    for l in open(log, errors='replace'):
        mm = re.search(r'(\S+) exit 0 seconds (\d+)', l)
        if mm and mm.group(1) in pos:
            secs[mm.group(1)] = int(mm.group(2))
def cone(ms):
    seen, todo = set(), list(ms)
    while todo:
        x = todo.pop()
        if x not in seen:
            seen.add(x); todo.extend(rev[x])
    return seen
def up(m):
    seen, todo = set(), list(imp[m])
    while todo:
        x = todo.pop()
        if x not in seen:
            seen.add(x); todo.extend(imp[x])
    return seen
def show(name, ms):
    c = cone(ms)
    print(f'{name}\t{len(c)}\t{sum(secs.get(x, 0) for x in c)}')
print('# total', len(order), 'modules', sum(secs.get(m, 0) for m in order), 's; without time:',
      [m for m in order if m not in secs][:5])
print('# cone\tmodules\tseconds')
for line in open(os.path.join(root, 'cones.in')):
    line = line.strip()
    if line and not line.startswith('#'):
        name, _, mods = line.partition(':')
        show(name.strip(), mods.split())
# family census
decl = re.compile(r'^\s*(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|structure|abbrev|instance)\s+(\S+)')
rows, defs = [], []
src = {}
for m in order:
    path = os.path.join(root, 'tree', m.replace('.', '/') + '.lean')
    src[m] = open(path, encoding='utf-8').read().split('\n')
    cur = ('', '')
    for i, l in enumerate(src[m]):
        d = decl.match(l)
        if d:
            cur = (d.group(1), d.group(2))
        if 'primePowFamily' in l and not l.lstrip().startswith(('/--', '--', '`')) and '/--' not in l:
            kind = 'hyp' if re.search(r'\(\w+ : [\w.]+ ∈ primePowFamily\)', l) else ('forall' if '∀ b ∈ primePowFamily' in l else 'other')
            rows.append((pos[m], m, i + 1, cur[0], cur[1], kind))
            if cur[0] in ('def', 'structure', 'abbrev') and cur[1] not in [x[1] for x in defs]:
                defs.append((m, cur[1]))
print('# family mentions\tpos\tmodule\tline\tkind\tdeclaration\tform')
for r in rows:
    print('F\t' + '\t'.join(str(x) for x in r))
print('# definitions over the family, with use sites (lines naming them, all modules)')
for m, d in defs:
    short = d.split('.')[-1]
    pat = re.compile(r'(?<![\w.])(?:\w+\.)*' + re.escape(short) + r'(?![\w\'])')
    n = sum(1 for mm in order for l in src[mm] if pat.search(l) and not l.lstrip().startswith('--'))
    nm = sum(1 for mm in order if any(pat.search(l) for l in src[mm]))
    print(f'D\t{pos[m]}\t{m}\t{d}\t{n}\t{nm}')
print('# interface lemma call sites')
for name in ('family_primePow', 'family_two_le', 'family_mod_four', 'family_mod_five', 'family_not_three',
             'family_not_five', 'family_even', 'pp_mem_primePow', 'powTwo_mem_pp'):
    n = sum(l.count(name) for mm in order for l in src[mm])
    nm = sum(1 for mm in order if any(name in l for l in src[mm]))
    print(f'I\t{name}\t{n}\t{nm}')
# slices: modules needed to recompile X after changing the set S (downstream of S and upstream of X, plus X)
for line in open(os.path.join(root, 'slices.in')):
    line = line.strip()
    if line and not line.startswith('#'):
        tgt, _, mods = line.partition(':')
        tgt = tgt.strip(); c = cone(mods.split()); u = up(tgt) | {tgt}
        need = [m for m in order if m in c and m in u]
        print(f'S\t{tgt}\t{len(need)}\t{sum(secs.get(x, 0) for x in need)}\t' + ' '.join(f'{x}({secs.get(x, 0)})' for x in need))
for line in open(os.path.join(root, 'imports.in')):
    m = line.strip()
    if m:
        print(f'M\t{m}\tpos {pos[m]}\timports: ' + ' '.join(imp[m]) + '\timported by: ' + ' '.join(rev[m]))
