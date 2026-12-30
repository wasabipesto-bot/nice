#!/usr/bin/env python3
# Second FAM audit (own script). Normalise a unified recursive diff so that two diffs of the same pair of trees,
# made with different directory names or at different times, compare equal.
# usage: norm_diff.py DIFF_FILE  -> prints: files, added lines, removed lines, total normalised lines, sha256,
#                                   and writes DIFF_FILE.norm beside it (on eventeo only; it holds source text).
# 'diff ...' lines -> 'diff <rel>'; '--- '/'+++ ' lines -> path with its first component dropped, no timestamp.
import hashlib, re, sys

def rel(p):
    p = p.split('\t')[0].strip()
    if p == '/dev/null':
        return p
    parts = p.split('/')
    for k, c in enumerate(parts):  # drop everything up to and including the tree's root directory
        if c in ('src', 'tree', 'a', 'b') or c.startswith(('src', 'tree')):
            return '/'.join(parts[k + 1:])
    return '/'.join(parts[1:])

out, files, add, rem = [], set(), 0, 0
for line in open(sys.argv[1], encoding='utf-8', errors='surrogateescape').read().split('\n'):
    if line.startswith('diff '):
        toks = line.split()
        out.append('diff ' + rel(toks[-1])); files.add(rel(toks[-1])); continue
    if line.startswith('--- ') or line.startswith('+++ '):
        out.append(line[:4] + rel(line[4:])); continue
    if line.startswith('Only in') or line.startswith('Binary files'):
        out.append(line); continue
    if line.startswith('+'):
        add += 1
    elif line.startswith('-'):
        rem += 1
    out.append(line)
while out and out[-1] == '':
    out.pop()
s = '\n'.join(out) + '\n'
open(sys.argv[1] + '.norm', 'w', encoding='utf-8', errors='surrogateescape').write(s)
print(f'files {len(files)} added {add} removed {rem} lines {len(out)} sha256 {hashlib.sha256(s.encode("utf-8", "surrogateescape")).hexdigest()}')
