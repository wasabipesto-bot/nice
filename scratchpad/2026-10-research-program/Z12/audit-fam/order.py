# ours (N5 audit): dependency order of the project modules under SRC, from their `import` lines alone.
# Prints one module name per line; a module comes after every project module it imports. Exits 1 on a cycle or
# on an import that is neither a project module nor Mathlib/Init/Std/Lean (printed to stderr).
import os, re, sys
src = sys.argv[1]
mods = {}
for d, _, fs in os.walk(src):
    for f in fs:
        if f.endswith('.lean'):
            rel = os.path.relpath(os.path.join(d, f), src)[:-5]
            mods[rel.replace(os.sep, '.')] = os.path.join(d, f)
deps, bad = {}, []
for m, p in mods.items():
    ds = set()
    for line in open(p, encoding='utf-8'):
        s = line.strip()
        if s.startswith('import '):
            for x in s[7:].split():
                if x in mods: ds.add(x)
                elif x.split('.')[0] in ('Mathlib', 'Init', 'Std', 'Lean'): pass
                else: bad.append((m, x))
    deps[m] = ds
for b in bad: print('foreign import', b, file=sys.stderr)
done, order = set(), []
while len(order) < len(mods):
    ready = sorted(m for m in mods if m not in done and deps[m] <= done)
    if not ready: print('cycle', file=sys.stderr); sys.exit(1)
    for m in ready: done.add(m); order.append(m)
print('\n'.join(order))
sys.exit(1 if bad else 0)
