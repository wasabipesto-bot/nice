import hashlib, os, sys
base = sys.argv[1]
r7 = base + '/r7-work'
def sha(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
def src(m):
    for d in (r7+'/src', r7+'/gen/lean', base+'/r6-work/src', base+'/audit12-work/eventeo'):
        p = '%s/%s.lean' % (d, m)
        if os.path.exists(p): return p
    raise SystemExit('missing '+m)
free = {'R7Check69M9','R7Data9','R7Tables9','R7Tabs9A','R7Tabs9B','R7CheckLine9','R7Data9Eq'} | \
       {'R7Rows9_%d%s' % (k,s) for k in range(1,6) for s in ('','_n4','_n56')}
man = [l.split('\t') for l in open(r7+'/gen/manifest_R7M3.tsv').read().splitlines()[222:]]
mods = [(m, h) for m, _, h, *_ in man]
for m, h in mods: assert sha(src(m)) == h, m
extra = ['R7Link','R7CheckM3H','R7AxiomsB','R7CheckAssembly','R7CheckRowM','R7CheckLineM','R7CheckField69big',
         'R7CheckFinal','R7CheckLedger','R7CheckRows9','R7IntH','R7IntM3','R6Remaining12','R7Remaining13',
         'R7CheckRemaining13','Audit12']
mods += [(m, sha(src(m))) for m in extra]
gen = {'R7Data9','R7Tables9','R7Lines9_0','R7Lines9_1'} | {'R7Rows9_%d%s' % (k,s) for k in range(1,6) for s in ('','_n4','_n56')}
ai = [m for m, _ in mods if m not in gen and not m.startswith('R7Check') or m in ('R7Check69M9','R7CheckLine9')]
ai = [m for m in ai if m not in ('R6Remaining12',)] + ['R7Check69M9SoundA','R7Check69M9SoundB','R7Check69M9SoundC','R7Check69M9SoundI','R7Check69M9SoundT','R7Check69M9SoundJ','R7CheckLine9Sound']
seen=set(); ai=[m for m in ai if not (m in seen or seen.add(m))]
with open(base+'/audit12-work/eventeo/order.txt','w') as f:
    for m, h in mods: f.write('%s %s.lean %s %s X\n' % (m, m, 'F' if m in free else 'M', h))
    hs = dict(mods)
    for m in ai: f.write('ai_%s %s.lean %s %s AI\n' % (m, m, 'F' if m in free else 'M', hs[m]))
with open(base+'/audit12-work/eventeo/sources.txt','w') as f:
    for m, _ in mods: f.write(src(m)+'\n')
print(len(mods), 'compile', len(ai), 'AI')
