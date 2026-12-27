#!/usr/bin/env python3
"""N13 (ours): for each declaration name in decls.in, the module(s) defining it, its position in the
import order, its length in lines (to the next declaration) and the number of other lines naming it.
Usage (on the builder, in ~/research/nice1-fam): python3 -I decls.py . < decls.in   (names and counts only)"""
import os, re, sys
root = sys.argv[1]
order = [l.strip() for l in open(os.path.join(root, 'order.txt')) if l.strip()]
pos = {m: i + 1 for i, m in enumerate(order)}
decl = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|structure|abbrev|instance|inductive)\s+(\S+)')
src = {m: open(os.path.join(root, 'tree', m.replace('.', '/') + '.lean'), encoding='utf-8').read().split('\n') for m in order}
starts = {}
for m in order:
    idx = [(i, decl.match(l)) for i, l in enumerate(src[m])]
    idx = [(i, d.group(1), d.group(2)) for i, d in idx if d]
    for k, (i, kind, name) in enumerate(idx):
        end = idx[k + 1][0] if k + 1 < len(idx) else len(src[m])
        starts.setdefault(name.split('.')[-1], []).append((m, i + 1, end - i, kind, name))
print('name\tmodule\tpos\tline\tlength\tkind\tuses(lines)\tuser modules')
for want in sys.stdin.read().split():
    short = want.split('.')[-1]
    pat = re.compile(r'(?<![\w])' + re.escape(short) + r'(?![\w\'])')
    hits = [x for x in starts.get(short, []) if x[4].endswith(want) or want.endswith(x[4])]
    uses = sum(1 for m in order for l in src[m] if pat.search(l)) - len(hits)
    um = sum(1 for m in order if any(pat.search(l) for l in src[m]))
    if not hits:
        print(f'{want}\tNOT FOUND\t\t\t\t\t{uses}\t{um}')
    for (m, line, ln, kind, name) in hits:
        print(f'{want}\t{m}\t{pos[m]}\t{line}\t{ln}\t{kind}\t{uses}\t{um}')
