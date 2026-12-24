# compare every theorem of the three sketch files with its definition in the round-12 sources (text level)
import re, os, sys, collections
sk, src = sys.argv[1], sys.argv[2]
def strip(s):
    s = re.sub(r'/-.*?-/', ' ', s, flags=re.S)
    s = re.sub(r'--[^\n]*', ' ', s)
    return s
def stmts(text):
    out = {}
    t = strip(text)
    for mt in re.finditer(r'\btheorem\s+(\S+)', t):
        name = mt.group(1); i = mt.end(); depth = 0; j = i; letpend = 0
        # statement ends at the first ':=' that is not the ':=' of a `let` (count lets)
        while j < len(t):
            if t.startswith('let ', j) or t.startswith('let\n', j): letpend += 1
            if t.startswith(':=', j):
                if letpend: letpend -= 1
                else: break
            j += 1
        out.setdefault(name, []).append(' '.join(t[i:j].split()))
    return out
S = {}
for f in ('R12Layer.lean', 'R12Ends.lean', 'R12Final.lean'):
    for k, v in stmts(open(os.path.join(sk, f)).read()).items(): S[k] = (f, v[0])
D = collections.defaultdict(list)
for f in sorted(os.listdir(src)):
    if not f.endswith('.lean'): continue
    for k, v in stmts(open(os.path.join(src, f)).read()).items():
        for x in v: D[k].append((f, x))
same = 0
for k, (f, v) in S.items():
    defs = D.get(k, [])
    if len(defs) != 1:
        print('DEFS', k, len(defs), [d[0] for d in defs])
    for g, w in defs:
        if w == v: same += 1; print('IDENTICAL', k, 'in', g)
        else: print('DIFFERENT', k, 'in', g, '\n  sketch:', v, '\n  source:', w)
print(len(S), 'sketch theorems;', same, 'identical definitions')
dup = [k for k, v in D.items() if len(v) > 1]
print('names defined more than once in the sources:', dup)
print('primed theorems:', sorted(k for k in D if k.endswith("'")))
