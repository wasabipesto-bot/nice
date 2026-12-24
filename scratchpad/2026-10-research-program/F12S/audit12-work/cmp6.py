import sys, hashlib, os, re
base = sys.argv[1]
txt = open(base+"/audit12-work/ev-ref6.txt").read().split("\n",1)[1]
shapart, logpart = txt.split('====\n')
ev = {l.split()[1][:-5]: l.split()[0] for l in shapart.splitlines() if l.strip()}
man = {l.split('\t')[0]: l.split('\t')[2] for l in open(base+'/r7-work/gen/manifest_R7M3.tsv').read().splitlines()[:222]}
ok = {}
for l in logpart.splitlines():
    m = re.match(r'^(\S+) exit (\d+)', l)
    if m: ok.setdefault(m.group(1), set()).add(m.group(2))
def sha(p): return hashlib.sha256(open(p,'rb').read()).hexdigest()
bad = []
for m, h in man.items():
    if ev.get(m) != h: bad.append(('manifest-mismatch', m))
    if '0' not in ok.get(m, set()): bad.append(('no-exit0', m))
for m in ['R6IntH','R6IntM3','R6Link','R6CheckM3S']:
    p = base+'/r6-work/src/%s.lean' % m
    iv = sha(p) if os.path.exists(p) else None
    print(m, 'ivory', (iv or 'ABSENT')[:16], 'eventeo', ev.get(m,'ABSENT')[:16], 'same' if iv == ev.get(m) else 'DIFF', 'exit0' if '0' in ok.get(m,set()) else 'NO-exit0')
print('222 manifest modules: problems', bad)
print('ivory r6 src hash check of 222:', sum(1 for m,h in man.items() for p in [base+'/r6-work/src/%s.lean'%m, base+'/r6-work/gen/lean4/%s.lean'%m] if os.path.exists(p) and sha(p)==h), 'match on ivory')
print('extra in eventeo ref6:', sorted(set(ev)-set(man)))
