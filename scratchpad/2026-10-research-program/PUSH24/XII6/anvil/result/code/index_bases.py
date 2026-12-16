"""One pass over the run's block outputs (own code).  python3 -I index_bases.py RUNDIR OUT
Writes OUT: one line per base that has any E or P line: "b nE_J nE_K nP maxJ maxK" (from the lines themselves)."""
import sys, os, gzip
d, out = sys.argv[1], sys.argv[2]
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
with open(out, 'w') as f:
    for i, lo, hi, n, s in blocks:
        cur = {}
        for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
            t = ln.split()
            if t[0] == 'E':
                r = cur.setdefault(int(t[1]), [0, 0, 0, 0, 0])
                if t[3] == 'J': r[0] += 1; r[3] = max(r[3], int(t[4]))
                else: r[1] += 1; r[4] = max(r[4], int(t[4]))
            elif t[0] == 'P':
                cur.setdefault(int(t[1]), [0, 0, 0, 0, 0])[2] += 1
        for b in sorted(cur):
            f.write('%d %s\n' % (b, ' '.join(map(str, cur[b]))))
