#!/usr/bin/env python3
"""N13 (ours): for each definition named on stdin, two UPPER bounds on the number of declarations that depend on it:
(1) all declarations in the modules that import its module, directly or not; (2) a closure by name: a declaration
in those modules counts when its text names the definition or an already counted declaration (short names, so
collisions only add). Usage (on the builder, in ~/research/nice1-fam): python3 -I deps.py . < deps.in
Prints names and counts only."""
import os, re, sys
root = sys.argv[1]
order = [l.strip() for l in open(os.path.join(root, 'order.txt')) if l.strip()]
decl = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|structure|abbrev|instance|inductive)\s+(\S+)')
imp = re.compile(r'^import\s+(\S+)')
tok = re.compile(r"[A-Za-z_][\w']*")
src, imports, decls = {}, {}, {}
for m in order:
    lines = open(os.path.join(root, 'tree', m.replace('.', '/') + '.lean'), encoding='utf-8').read().split('\n')
    src[m] = lines
    imports[m] = {x.group(1) for x in map(imp.match, lines) if x} & set(order)
    idx = [(i, d.group(2)) for i, d in ((i, decl.match(l)) for i, l in enumerate(lines)) if d]
    decls[m] = [(name.split('.')[-1], set(tok.findall('\n'.join(lines[i:(idx[k + 1][0] if k + 1 < len(idx) else len(lines))]))))
                for k, (i, name) in enumerate(idx)]
total = sum(len(v) for v in decls.values())
print(f'declarations in the tree (textual)\t{total}')
print('definition\tmodule\tmodules downstream\tdeclarations downstream (1)\tclosure by name (2)')
for want in sys.stdin.read().split():
    homes = [m for m in order if any(s == want for s, _ in decls[m])]
    if not homes:
        print(f'{want}\tNOT FOUND'); continue
    home = homes[0]
    cone = {home}
    for m in order:
        if imports[m] & cone: cone.add(m)
    n1 = sum(len(decls[m]) for m in cone) - 1
    seen, n2 = {want}, 0
    for m in order:
        if m not in cone: continue
        for s, toks in decls[m]:
            if s == want and m == home: continue
            if toks & seen:
                seen.add(s); n2 += 1
    print(f'{want}\t{home}\t{len(cone) - 1}\t{n1}\t{n2}')
