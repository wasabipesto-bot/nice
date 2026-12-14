"""s2: for every base with an end >= ceil(m/10) (E lines of the all-digit runs), the cofactor G = m / P(m),
P(m) the largest prime factor; and the same for end-passing pairs.  Usage: python3 -I s2_cofactor.py 'GLOB' ..."""
import sys, glob, math
from collections import Counter, defaultdict

def lpf(n):
    P, d = 1, 2
    while d * d <= n:
        while n % d == 0:
            P = max(P, d); n //= d
        d += 1
    return max(P, n) if n > 1 else P

Eb = defaultdict(int); Pb = set()
for pat in sys.argv[1:]:
    for fn in glob.glob(pat):
        for ln in open(fn):
            if ln[0] == 'E':
                p = ln.split(); b = int(p[1]); e = int(p[4])
                if b > 1000 and e >= math.ceil((b - 1) / 10): Eb[b] = max(Eb[b], e)
            elif ln[0] == 'P':
                b = int(ln.split()[1])
                if b > 1000: Pb.add(b)
cE = Counter(); cP = Counter(); best = {}
for b in Eb:
    m = b - 1; G = m // lpf(m); cE[G] += 1
    best[G] = max(best.get(G, 0), Eb[b] / m)
for b in Pb:
    m = b - 1; cP[m // lpf(m)] += 1
print('# bases 1001..10^6 with an end >= m/10:', len(Eb), ' with an end-passing pair:', len(Pb))
print('# G = m/P(m): bases with a long end (max end/m), bases with a pair')
for G in sorted(set(cE) | set(cP)):
    print(f'G={G:8d}  long {cE[G]:6d} (max {best.get(G,0):.4f})  pairs {cP[G]:6d}')
