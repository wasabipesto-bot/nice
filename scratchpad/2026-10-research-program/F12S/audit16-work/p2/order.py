import re, glob, os, sys
d = sys.argv[1]
mods = {os.path.basename(f)[:-5]: [l.split()[1] for l in open(f) if l.startswith('import ')] for f in glob.glob(d + '/R11*.lean')}
order, seen = [], set()
def visit(m):
    if m in seen: return
    seen.add(m)
    for i in mods[m]:
        if i in mods: visit(i)
    order.append(m)
for m in sorted(mods, key=lambda x: (x.startswith('R11Check'), x)): visit(m)
print('\n'.join(order))
