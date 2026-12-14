#!/usr/bin/env python3
"""Progress of the Anvil run.   python3 -I progress.py RUNDIR [T1|T2]      (default T2; prints and writes progress.txt)

Counts, for the tier, complete blocks (done/blk_NNNNN.out.gz), blocks in progress (claims), failed blocks
(failed/NNNNN), live jobs (alive/JOB touched in the last 10 minutes), bases done and the cost fraction done (by sum
of b; the cost per base is k*b), and the rate over the last hour (from the done files' times) with the time left at
that rate.  The last line is "all done" exactly when every block of the tier is complete."""
import sys, os, time, datetime

d = sys.argv[1]; tier = sys.argv[2] if len(sys.argv) > 2 else 'T2'
here = os.path.dirname(os.path.abspath(__file__))
hi_t = int(os.popen('python3 -I %s/blocks.py tier %s' % (here, tier)).read())
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
blocks = [x for x in blocks if x[2] <= hi_t]
ls = lambda sub: set(os.listdir(os.path.join(d, sub))) if os.path.isdir(os.path.join(d, sub)) else set()
done_f, claims, failed, alive = ls('done'), ls('claims'), ls('failed'), ls('alive')
now = time.time()
tot_b = sum(x[3] for x in blocks); tot_s = sum(x[4] for x in blocks)
nd = db = ds = 0; recent = 0; running = 0; nfail = 0
for i, lo, hi, n, s in blocks:
    f = 'blk_%05d.out.gz' % i
    if f in done_f:
        nd += 1; db += n; ds += s
        if now - os.path.getmtime(os.path.join(d, 'done', f)) < 3600:
            recent += s
    elif '%05d' % i in failed:
        nfail += 1
    elif '%05d' % i in claims:
        running += 1
live = [j for j in alive if now - os.path.getmtime(os.path.join(d, 'alive', j)) < 600]
fmt = lambda t: datetime.datetime.fromtimestamp(t, datetime.timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
out = ['as of %s, tier %s (bases up to %d)' % (fmt(now), tier, hi_t),
       'blocks done %d of %d; bases done %d of %d; cost fraction done %.4f' % (nd, len(blocks), db, tot_b, ds / tot_s),
       'blocks in progress %d; FAILED blocks %d%s; live jobs %d (%s)' % (
           running, nfail, ' (see failed/ and logs/: send them back)' if nfail else '', len(live), ' '.join(sorted(live)) or '-')]
if recent and nd < len(blocks):
    left = (tot_s - ds) / recent
    out.append('rate over the last hour: %.4f of the tier per hour; at that rate %.1f h left (completion %s)' % (
        recent / tot_s, left, fmt(now + 3600 * left)))
if nd == len(blocks):
    out.append('all done')
s = '\n'.join(out) + '\n'
try:
    tmp = os.path.join(d, 'progress.txt.%s.%d' % (os.uname().nodename, os.getpid()))
    open(tmp, 'w').write(s); os.replace(tmp, os.path.join(d, 'progress.txt'))
except OSError:
    pass
print(s, end='')
