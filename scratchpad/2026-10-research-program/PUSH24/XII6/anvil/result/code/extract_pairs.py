"""Print "b a c" for every P line of the run at the bases listed (first column of each file) (own code).
python3 -I extract_pairs.py RUNDIR LIST [LIST ...]"""
import sys, os, gzip, bisect
d = sys.argv[1]
bases = set()
for f in sys.argv[2:]:
    for l in open(f):
        if l.strip() and l.split()[0].isdigit(): bases.add(int(l.split()[0]))
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
his = [x[2] for x in blocks]
for i in sorted(set(bisect.bisect_left(his, b) for b in bases)):
    for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
        if ln[0] == 'P':
            t = ln.split()
            if int(t[1]) in bases: print(t[1], t[2], t[3])
