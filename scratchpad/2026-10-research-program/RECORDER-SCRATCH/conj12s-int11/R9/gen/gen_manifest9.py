"""Round 9 manifest draft (builder B): import closure of the given top modules over our source trees.
Usage: python3 -I gen_manifest9.py TOP [TOP ...] < eventeo_listing   (listing: 'sha256  src/Name.lean' lines
followed by 'MTIME Name.olean <iso>' lines, from one ssh call). Writes the table to stdout."""
import sys, os, re, hashlib
F = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ROOTS = [('r9-work/src', 9), ('r8-work/src', 8), ('r7-work/src', 7), ('r6-work/src', 6), ('sketch/layerI', 'I')]
def find(mod):
    for d, rnd in ROOTS:
        p = os.path.join(F, d, mod + '.lean')
        if os.path.exists(p):
            return p, rnd
    return None, None
def imports(p):
    out = []
    for line in open(p, encoding='utf-8'):
        m = re.match(r'^import\s+(\S+)', line)
        if m: out.append(m.group(1))
        elif line.strip() and not line.startswith('import') and not line.startswith('--'): break
    return out
ev_sha, ev_mt = {}, {}
for line in sys.stdin:
    parts = line.split()
    if len(parts) == 2 and parts[1].startswith('src/'):
        ev_sha[parts[1][4:-5]] = parts[0]
    elif len(parts) == 3 and parts[0] == 'MTIME':
        ev_mt[parts[1][:-6]] = parts[2]
order, seen, ext = [], set(), set()
def visit(mod):
    if mod in seen: return
    seen.add(mod)
    p, rnd = find(mod)
    if p is None:
        ext.add(mod); return
    for i in imports(p): visit(i)
    order.append((mod, p, rnd))
for top in sys.argv[1:]: visit(top)
notes = {}
for d, rnd in ROOTS[:4]:
    nd = os.path.join(F, d.split('/')[0])
    for n in sorted(os.listdir(nd)):
        if n.startswith('NOTES-') and n.endswith('.md'):
            notes.setdefault(rnd, []).append((n, open(os.path.join(nd, n), encoding='utf-8').read()))
def who(mod, rnd):
    for n, txt in notes.get(rnd, []):
        if re.search(r'\b' + re.escape(mod) + r'\b', txt): return f'r{rnd}-work/{n}'
    return '-'
print(f'Closure of {", ".join(sys.argv[1:])}: {len(order)} modules of ours; external (Mathlib, package, Lumen, '
      f'WeylTop, other layers): {", ".join(sorted(ext))}')
for mod, p, rnd in order:
    b = open(p, 'rb').read()
    sha = hashlib.sha256(b).hexdigest()
    nl = b.count(b'\n')
    same = 'eventeo=ivory' if ev_sha.get(mod) == sha else ('eventeo DIFFERS' if mod in ev_sha else 'not on eventeo')
    print(f'{mod:24s} {sha} {nl:6d} lines | round {rnd} | olean {ev_mt.get(mod, "MISSING")} | {same} | notes {who(mod, rnd)}')
