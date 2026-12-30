#!/usr/bin/env python3
# Second FAM audit (own script). Order and completeness of a module order file against the imports of the sources.
# usage: order_check.py SRC_DIR ORDER_FILE
# Every .lean file under SRC_DIR is a module (path with '/' -> '.', '.lean' dropped). Imports are read from the
# file header (comments skipped; 'prelude', 'module', 'import', 'public import', 'meta import', 'import all' forms).
# Reports: files missing from the order, order lines without a file, duplicates, and every project import that
# does not come earlier in the order. Prints only names and counts.
import os, re, sys
from collections import Counter

def strip_comments(text):
    out, i, n, depth = [], 0, len(text), 0
    while i < n:
        if depth == 0 and text.startswith('--', i):
            j = text.find('\n', i)
            i = n if j < 0 else j
            continue
        if text.startswith('/-', i):
            depth += 1; i += 2; continue
        if depth > 0 and text.startswith('-/', i):
            depth -= 1; i += 2; continue
        if depth == 0:
            out.append(text[i])
        elif text[i] == '\n':
            out.append('\n')
        i += 1
    return ''.join(out)

def header_imports(path):
    toks = strip_comments(open(path, encoding='utf-8').read()).split()
    imps, i = [], 0
    while i < len(toks):
        t = toks[i]
        if t in ('prelude', 'module'):
            i += 1; continue
        if t in ('public', 'private', 'meta') and i + 1 < len(toks) and toks[i + 1] in ('import', 'meta'):
            i += 1; continue
        if t == 'import':
            i += 1
            if i < len(toks) and toks[i] == 'all':
                i += 1
            if i < len(toks):
                imps.append(toks[i]); i += 1
            continue
        break
    return imps

src, order_file = sys.argv[1], sys.argv[2]
mods = {}
for root, _, files in os.walk(src):
    for f in files:
        if f.endswith('.lean'):
            p = os.path.join(root, f)
            mods[os.path.relpath(p, src)[:-5].replace(os.sep, '.')] = p
others = sorted(os.path.relpath(os.path.join(r, f), src) for r, _, fs in os.walk(src) for f in fs if not f.endswith('.lean'))
order = [l.strip() for l in open(order_file) if l.strip()]
cnt = Counter(order)
pos = {}
for k, m in enumerate(order):
    pos.setdefault(m, k)
print(f"lean files {len(mods)}; non-lean files {len(others)} {others}")
print(f"order lines {len(order)}; distinct {len(cnt)}; duplicates {[m for m, c in cnt.items() if c > 1]}")
print(f"files not in order: {sorted(set(mods) - set(cnt))}")
print(f"order lines without a file: {sorted(set(cnt) - set(mods))}")
viol, ext, nproj = [], Counter(), 0
for m, p in mods.items():
    for imp in header_imports(p):
        if imp in mods:
            nproj += 1
            if m in pos and (imp not in pos or pos[imp] >= pos[m]):
                viol.append((m, imp))
        else:
            ext[imp.split('.')[0]] += 1
print(f"project import edges {nproj}; external imports by root {dict(sorted(ext.items()))}")
print(f"order violations (module, import not earlier): {len(viol)} {sorted(viol)}")
