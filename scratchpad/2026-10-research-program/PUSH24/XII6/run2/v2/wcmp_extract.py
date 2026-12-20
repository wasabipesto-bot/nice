"""run2 v2 (c): extract the first run's W lines for the bases in wcmp_bases.txt from its merged block outputs.
python3 -I wcmp_extract.py RESULTSDIR wcmp_bases.txt > run1_W.txt"""
import sys, os, gzip, glob
want = set(int(x) for x in open(sys.argv[2]).read().split())
files = sorted(glob.glob(os.path.join(sys.argv[1], "run", "done", "blk_*.out.gz")))
n = 0
for f in files:
    with gzip.open(f, "rt") as fh:
        for l in fh:
            if l.startswith("W ") and int(l.split()[1]) in want:
                sys.stdout.write(l); n += 1
sys.stderr.write("files %d, W lines %d\n" % (len(files), n))
