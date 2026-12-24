import sys, re
base = sys.argv[1]
txt = open(base+'/audit12-work/ev-ref6.txt').read().split('\n',1)[1]
shapart, logpart = txt.split('====\n')
ev = {l.split()[1][:-5]: l.split()[0] for l in shapart.splitlines() if l.strip()}
man = {}
for l in open(base+'/r6-work/pkg/MANIFEST-R6.txt'):
    m = re.match(r'^\s*(R6\w+)\t(\d+)\t([0-9a-f]{64})\t', l)
    if m: man[m.group(1)] = m.group(3)
ok = {}
for l in logpart.splitlines():
    m = re.match(r'^(\S+) exit (\d+)', l)
    if m: ok.setdefault(m.group(1), set()).add(m.group(2))
r7 = {l.split('\t')[0]: l.split('\t')[2] for l in open(base+'/r7-work/gen/manifest_R7M3.tsv').read().splitlines()[:222]}
print('MANIFEST-R6 tsv entries:', len(man))
print('his src != MANIFEST-R6:', [m for m in man if ev.get(m) != man[m]])
print('no exit 0 in his logs:', [m for m in man if '0' not in ok.get(m, set())])
print('R7 manifest first-222 != MANIFEST-R6:', [m for m in r7 if r7[m] != man.get(m)], 'names differ:', set(r7) ^ set(man))
