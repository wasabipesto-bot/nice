#!/usr/bin/env python3
"""N13 (ours): how each declaration that holds a membership in the family uses it. For every declaration
with a binder (N : x ∈ primePowFamily), or with a statement "∀ b ∈ primePowFamily" whose proof introduces
the membership by `intro b N` / `fun b N` / `rintro b N`, list what N is passed to. A membership is OPENED
when N is the subject of obtain/rcases/cases/match/simp-at/rw-at/unfold-at or of a projection (N.1, N.2).
Usage (on the builder, in ~/research/nice1-fam): python3 -I opens.py .   (names and counts only)"""
import os, re, sys, collections
root = sys.argv[1]
order = [l.strip() for l in open(os.path.join(root, 'order.txt')) if l.strip()]
decl = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|structure|abbrev|instance)\s+(\S+)')
callee = collections.Counter(); opened = []; ndecl = 0; nuse = 0; unnamed = []
for m in order:
    L = open(os.path.join(root, 'tree', m.replace('.', '/') + '.lean'), encoding='utf-8').read().split('\n')
    idx = [i for i, l in enumerate(L) if decl.match(l)] + [len(L)]
    for a, b in zip(idx, idx[1:]):
        body = L[a:b]; text = '\n'.join(body)
        if 'primePowFamily' not in text or text.lstrip().startswith('def _root_.Niceness.primePowFamily'):
            continue
        name = decl.match(L[a]).group(2)
        names = set(re.findall(r'\((\w+) : [\w.]+ ∈ primePowFamily\)', text))
        if '∀ b ∈ primePowFamily' in text or 'b ∈ primePowFamily →' in text:
            for mm in re.finditer(r'(?:intro|rintro|fun)\s+((?:[\w₀-₉\'_]+\s+)+)', text):
                toks = mm.group(1).split()
                if 'b' in toks and toks.index('b') + 1 < len(toks):
                    names.add(toks[toks.index('b') + 1])
        if not names:
            unnamed.append(m + ':' + name); continue
        ndecl += 1
        for l in body[1:] if True else body:
            for N in names:
                for mm in re.finditer(r'(?<![\w.])' + re.escape(N) + r'(?![\w\'])(\.\d|\.\w+)?', l):
                    if re.search(r'\(' + re.escape(N) + r' : ', l):
                        continue
                    nuse += 1
                    pre = l[:mm.start()].rstrip()
                    if mm.group(1) or re.search(r'(obtain|rcases|cases|match)\b[^=]*:=\s*$', pre) or \
                       re.search(r'(rcases|cases|match)\s*$', pre) or re.search(r'\bat\s*$', pre):
                        opened.append((m, name, l.strip()[:40]))
                    else:
                        t = re.findall(r'[A-Za-z_][\w.\']*', pre)
                        callee[t[-1] if t else '?'] += 1
print('declarations holding a named membership:', ndecl, ' uses of it:', nuse)
print('opened (destructured, rewritten or projected):', len(opened))
for o in opened:
    print('  OPEN', o[0], o[1])
print('declarations with the family in the statement but no named membership found:', len(unnamed))
print('  ' + ' '.join(unnamed))
print('passed to (last identifier before the membership), by count:')
print('  ' + ', '.join(f'{k} {v}' for k, v in callee.most_common()))
