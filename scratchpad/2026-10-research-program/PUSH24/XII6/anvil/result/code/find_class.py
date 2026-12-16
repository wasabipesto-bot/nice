"""List the E lines of one class (own code).  python3 -I find_class.py RUNDIR g Q tau"""
import sys, os, gzip, math
d = sys.argv[1]; want = tuple(map(int, sys.argv[2:5]))
def cls(x, m):
    g = math.gcd(x * x, m); M = g * m; X = x ** 3; best = None
    for Q in range(1, 31):
        r = Q * X % M; t = r - M if 2 * r > M else r
        if math.gcd(Q, (Q * X - t) // M) != 1: continue
        key = (Q * abs(t), Q)
        if best is None or key < best[0]: best = (key, Q, abs(t))
    return (g, best[1], best[2])
for l in open(os.path.join(d, 'blocks.txt')):
    i = int(l.split()[0])
    for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
        if ln[0] == 'E':
            t = ln.split()
            if math.gcd(int(t[2]) ** 2, int(t[1]) - 1) == want[0] and cls(int(t[2]), int(t[1]) - 1) == want: print(ln.strip())
