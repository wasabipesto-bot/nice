# manifest.py (builder D): import closure of a module in ~/research/f12s-r6/src, in a valid build order,
# with lines, sha256 and whether the file contains `decide +kernel`.   usage: python3 manifest.py SRC ROOT
import sys, os, re, hashlib
src, root = sys.argv[1], sys.argv[2]
seen = {}; order = []
def deps(m):
    p = os.path.join(src, m + '.lean')
    if not os.path.exists(p): return None
    return [l.split()[1] for l in open(p, encoding='utf-8') if l.startswith('import ')]
def visit(m):
    if m in seen: return
    seen[m] = True
    d = deps(m)
    if d is None: return
    for x in d: visit(x)
    order.append(m)
visit(root)
for m in order:
    p = os.path.join(src, m + '.lean'); b = open(p, 'rb').read()
    t = b.decode('utf-8')
    print('%s\t%d\t%s\t%d' % (m, t.count('\n'), hashlib.sha256(b).hexdigest(), t.count('decide +kernel')))
