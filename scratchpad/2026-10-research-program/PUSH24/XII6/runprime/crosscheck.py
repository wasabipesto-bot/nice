"""Cross-machine check: the prime-m run on eventeo against the cluster run to 16,000,000, base by base.

python3 -I crosscheck.py PRIME_RUNDIR CLUSTER_RUNDIR

Both runs were made by the same program (bridge.c), so this is a check of the machines and of the run
machinery, not of the program. For every base of the prime run, the set of its output lines (every line whose
second field is the base: S, E, P, W, ...) must be byte-identical to the cluster run's lines for that base.
Prints counts and a last line IDENTICAL or DIFFERENT. Reads only; writes nothing.
"""
import sys, os, gzip, glob

prime, cluster = sys.argv[1:3]

mine = {}
for fn in sorted(glob.glob(os.path.join(prime, 'done', 'blk_*.out.gz'))):
    for ln in gzip.open(fn, 'rt'):
        t = ln.split()
        if len(t) < 2 or t[0] == 'DONE':
            continue
        mine.setdefault(int(t[1]), []).append(ln.rstrip('\n'))
lo, hi = min(mine), max(mine)
print('prime run: %d bases with lines, %d lines, bases %d .. %d' % (len(mine), sum(map(len, mine.values())), lo, hi))

theirs = {}
nblk = 0
for row in open(os.path.join(cluster, 'blocks.txt')):
    t = row.split()
    idx, first, last = int(t[0]), int(t[1]), int(t[2])
    if last < lo or first > hi + 1:
        continue
    nblk += 1
    for ln in gzip.open(os.path.join(cluster, 'done', 'blk_%05d.out.gz' % idx), 'rt'):
        u = ln.split()
        if len(u) < 2 or u[0] == 'DONE':
            continue
        b = int(u[1])
        if b in mine:
            theirs.setdefault(b, []).append(ln.rstrip('\n'))
print('cluster run: %d blocks read, %d of the prime run\'s bases found' % (nblk, len(theirs)))

same = diff = missing = 0
shown = 0
for b in sorted(mine):
    if b not in theirs:
        missing += 1
        if shown < 10:
            print('MISSING in cluster run:', b); shown += 1
    elif mine[b] == theirs[b]:
        same += 1
    else:
        diff += 1
        if shown < 10:
            print('DIFFERENT at', b); print('  eventeo:', mine[b][:3]); print('  cluster:', theirs[b][:3]); shown += 1
print('bases compared %d: identical %d, different %d, missing %d' % (len(mine), same, diff, missing))
print('IDENTICAL' if diff == 0 and missing == 0 and same == len(mine) else 'DIFFERENT')
