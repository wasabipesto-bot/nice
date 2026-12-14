#!/usr/bin/env python3
"""Progress of a prime-m bridge run.   python3 -I progress.py RUNDIR      (rewrites RUNDIR/progress.txt and prints it)

Counts complete blocks (done/blk_NNNN.out.gz) and their bases, the bases finished inside blocks in progress
(DONE lines of out/*.tmp), the fraction of the total cost (sum of b, the cost being k*b per base) and, from the start
time and cost fraction in logs/start.txt (written by start.sh), an estimated completion time. The last line is "all done" exactly when every block is
complete (a complete block is a renamed .gz; merge.py verifies the contents)."""
import sys, os, glob, time, datetime

d = sys.argv[1]
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
nbases = sum(x[1] for x in blocks); total = sum(x[4] for x in blocks)
done = [x for x in blocks if os.path.exists(os.path.join(d, 'done', 'blk_%04d.out.gz' % x[0]))]
db = sum(x[1] for x in done); ds = sum(x[4] for x in done)
fb = fs = 0
for fn in glob.glob(os.path.join(d, 'out', '*.tmp')):
    try:
        for l in open(fn):
            if l.startswith('DONE '):
                fb += 1; fs += int(l.split()[1])
    except OSError:
        pass
failed = len(glob.glob(os.path.join(d, 'out', '*.failed')))
claimed = len(glob.glob(os.path.join(d, 'claims', '*')))
now = time.time()
fmt = lambda t: datetime.datetime.fromtimestamp(t, datetime.timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
out = ['as of %s' % fmt(now),
       'blocks done %d of %d; bases done %d of %d; claimed (incl. done and failed) %d; failed blocks %d' % (
           len(done), len(blocks), db, nbases, claimed, failed),
       'bases finished inside running blocks %d; cost fraction done %.4f (sum of b)' % (fb, (ds + fs) / total)]
try:
    t0, f0 = map(float, open(os.path.join(d, 'logs', 'start.txt')).read().split()[:2])
    frac = (ds + fs) / total
    if frac > f0 and len(done) < len(blocks):
        out.append('(re)started %s at cost fraction %.4f; at the mean rate since then: completion %s' % (
            fmt(t0), f0, fmt(t0 + (now - t0) * (1 - f0) / (frac - f0))))
except (OSError, ValueError, IndexError):
    pass
if len(done) == len(blocks):
    out.append('all done')
s = '\n'.join(out) + '\n'
tmp = os.path.join(d, 'progress.txt.%d' % os.getpid())
open(tmp, 'w').write(s); os.replace(tmp, os.path.join(d, 'progress.txt'))
print(s, end='')
