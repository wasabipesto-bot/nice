import hashlib, os, sys, collections
root = sys.argv[1]
man = sys.argv[2]
rows = []
inper = False
for line in open(man):
    if line.startswith('PER-FILE TABLE'): inper = True; continue
    if inper:
        if not line.startswith('  '): break
        p = line.strip().split('\t')
        rows.append(p)
files = collections.defaultdict(list)
for dp, dn, fn in os.walk(root):
    for f in fn:
        if f.endswith('.lean'):
            files[f[:-5]].append(os.path.join(dp, f))
ok=0
for mod, nl, sha, k in rows:
    cands = files.get(mod, [])
    if not cands:
        print('MISSING', mod); continue
    hs = []
    for c in cands:
        h = hashlib.sha256(open(c,'rb').read()).hexdigest()
        n = open(c,'rb').read().count(b'\n')
        hs.append((c, h==sha, n))
    good = [c for c,m,n in hs if m]
    if good: ok+=1
    else: print('MISMATCH', mod, hs)
    if len(cands)>1: print('MULTI', mod, [(c,m) for c,m,n in hs])
print('rows', len(rows), 'ok', ok)
