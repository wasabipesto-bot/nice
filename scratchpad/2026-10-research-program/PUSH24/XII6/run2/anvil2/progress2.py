#!/usr/bin/env python3
"""Progress of the second C12 run.   python3 -I progress2.py RUNDIR      (Python 3.6+; prints and writes progress2.txt)

Counts blocks done (done/NNNNN.gz), blocks in progress (a claim of a live job), FAILED blocks (failed/NNNNN), blocks
remaining, bases done of 12,000,000, the share of the estimated cost done (by the blocks' weights), live jobs
(alive/JOB touched in the last 10 minutes), the rate over the last hour and the time left at that rate.
The last line is "all done" exactly when every block is complete.  If run/HALT exists (a failed block stopped the
run), it says RUN HALTED with the reason."""
import sys, os, time

d = sys.argv[1] if len(sys.argv) > 1 else 'run'
blocks = [tuple(int(x) for x in l.split()) for l in open(os.path.join(d, 'blocks2.txt')) if l.strip()]


def listdir(sub):
    p = os.path.join(d, sub)
    return set(os.listdir(p)) if os.path.isdir(p) else set()


now = time.time()
done_f, failed_f, alive_f = listdir('done'), listdir('failed'), listdir('alive')
live = sorted(j for j in alive_f if not j.startswith('.') and now - os.path.getmtime(os.path.join(d, 'alive', j)) < 600)
tot_n = sum(x[3] for x in blocks); tot_w = sum(x[4] for x in blocks)
nd = bd = wd = wrecent = nfail = nrun = 0
for i, first, last, n, w in blocks:
    name = '%05d' % i
    if name + '.gz' in done_f:
        nd += 1; bd += n; wd += w
        try:
            if now - os.path.getmtime(os.path.join(d, 'done', name + '.gz')) < 3600:
                wrecent += w
        except OSError:
            pass
    elif name in failed_f:
        nfail += 1
    else:
        cdir = os.path.join(d, 'claims', name)
        if os.path.isdir(cdir):
            for g in os.listdir(cdir):
                try:
                    owner = open(os.path.join(cdir, g, 'owner')).read().split()
                except (IOError, OSError):
                    continue
                if owner and owner[0] in live:
                    nrun += 1; break


def utc(t):
    return time.strftime('%Y-%m-%d %H:%M UTC', time.gmtime(t))


out = ['as of %s' % utc(now),
       'blocks done %d of %d; bases done %d of %d; estimated cost done %.4f' % (nd, len(blocks), bd, tot_n, wd / float(tot_w)),
       'blocks in progress %d; blocks not started %d; FAILED blocks %d%s' % (
           nrun, len(blocks) - nd - nfail - nrun, nfail, ' (see run/failed/: send it back)' if nfail else ''),
       'live jobs %d: %s' % (len(live), ' '.join(live) or '-')]
if wrecent and nd < len(blocks):
    left = (tot_w - wd) / float(wrecent)
    out.append('rate over the last hour: %.4f of the run per hour; at that rate %.1f h left (about %s)'
               % (wrecent / float(tot_w), left, utc(now + 3600 * left)))
if os.path.exists(os.path.join(d, 'HALT')):
    out.append('RUN HALTED: ' + open(os.path.join(d, 'HALT')).read().strip())
    out.append('do not resubmit; send the results back (see README)')
if nd == len(blocks):
    out.append('all done')
elif nfail and nd + nfail == len(blocks):
    out.append('finished except %d FAILED blocks' % nfail)
s = '\n'.join(out) + '\n'
try:
    tmp = os.path.join(d, 'progress2.txt.%s.%d' % (os.uname()[1], os.getpid()))
    with open(tmp, 'w') as f:
        f.write(s)
    os.replace(tmp, os.path.join(d, 'progress2.txt'))
except OSError:
    pass
sys.stdout.write(s)
