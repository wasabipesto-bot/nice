#!/usr/bin/env python3
"""Pick the bases for the compare12.py test and extract the first run's lines for them (test only).
    python3 -I pick_bases.py RUN1DIR OUTDIR     -> OUTDIR/cmp_bases.txt, OUTDIR/cmp_run1.txt
Bases: every b in 1,000,002..1,000,300 (b % 5 != 1); 20 bases above 8*10^6 with an E..J line in run 1 (the first
found, walking sampled blocks of the upper half in order); 10 bases with b % 5 == 0 above 8*10^6 with an E..K line; the bases
15,999,990..16,000,000."""
import sys, os, gzip
d, out = sys.argv[1], sys.argv[2]
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
def lines_of(i):
    return gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt').read().split('\n')
want = [b for b in range(1000002, 1000301) if b % 5 != 1] + [b for b in range(15999990, 16000001) if b % 5 != 1]
ej, ek = [], []
up = [x for x in blocks if x[1] >= 8000000]
for x in up[::max(1, len(up) // 60)]:
    for l in lines_of(x[0]):
        p = l.split()
        if p[:1] == ['E']:
            b = int(p[1])
            if p[3] == 'J' and len(ej) < 20 and b not in ej: ej.append(b)
            if p[3] == 'K' and b % 5 == 0 and len(ek) < 10 and b not in ek: ek.append(b)
    if len(ej) >= 20 and len(ek) >= 10: break
# bases with a first-run word through the congruence at b % 5 == 0: c12x v1 checks that word by schoolbook
# multiplication (hours at these sizes), so they are left out of this test (listed in the output)
heavy = set()
for x in up[::max(1, len(up) // 60)][:10]:
    for l in lines_of(x[0]):
        if l.startswith('W '):
            heavy.add(int(l.split()[1]))
cand = sorted(set(want + ej + ek))
bases = [b for b in cand if not (b % 5 == 0 and b in heavy)]
print('left out (first-run W word at b %% 5 == 0): %s' % sorted(set(cand) - set(bases)))
need = set(bases); got = []
for i, lo, hi, n, s in blocks:
    if any(lo < b <= hi for b in bases):
        for l in lines_of(i):
            p = l.split()
            if len(p) > 1 and p[0] in ('E', 'P', 'W', 'S') and int(p[1]) in need: got.append(l)
open(os.path.join(out, 'cmp_bases.txt'), 'w').write(''.join('%d\n' % b for b in bases))
open(os.path.join(out, 'cmp_run1.txt'), 'w').write('\n'.join(got) + '\n')
print('bases %d (E..J picks %d, E..K picks at b %% 5 == 0: %d); run-1 lines %d; S lines %d'
      % (len(bases), len(ej), len(ek), len(got), sum(1 for l in got if l.startswith('S '))))
