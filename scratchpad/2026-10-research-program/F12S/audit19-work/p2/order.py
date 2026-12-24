# topological order of the R12 modules and the list of their non-R12 imports
import os, re, sys
d = sys.argv[1]; mods = sorted(f[:-5] for f in os.listdir(d) if f.endswith('.lean'))
imp = {}; ext = {}
for m in mods:
    ims = re.findall(r'^import\s+(\S+)', open(os.path.join(d, m + '.lean')).read(), re.M)
    imp[m] = [i for i in ims if i in mods]
    for i in ims:
        if i not in mods: ext.setdefault(i, []).append(m)
order, seen = [], set()
def visit(m, stack=()):
    if m in seen: return
    if m in stack: raise SystemExit('CYCLE ' + ' -> '.join(stack + (m,)))
    for i in imp[m]: visit(i, stack + (m,))
    seen.add(m); order.append(m)
for m in mods: visit(m)
open(sys.argv[2], 'w').write('\n'.join(order) + '\n')
print(len(order), 'modules, acyclic')
for k in sorted(ext): print('EXT', k, '<-', ' '.join(ext[k]))
