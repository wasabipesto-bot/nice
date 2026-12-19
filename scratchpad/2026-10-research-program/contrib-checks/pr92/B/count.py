"""Planning measurement: exact number of unit digits satisfying the necessary condition of PR 92
(headline list: x^2 = +-N, N <= 5, or H_1/H_-1 <= 231, H_2/H_-2 <= 159; refined list as in the statement)
at random moduli m in [1.6e7, 1e9) and at chosen moduli.  Usage: python3 -I count.py SEED NRANDOM [m ...]"""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util
spec = importlib.util.spec_from_file_location('candmod', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cand.py'))
from math import gcd

src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cand.py')).read().replace('\nmain()\n', '\n')
ns = {}
exec(compile(src, 'cand.py', 'exec'), ns)
factor, roots_mod, divisors, tags = ns['factor'], ns['roots_mod'], ns['divisors'], ns['tags']

def count(m, rng):
    F = factor(m)
    S = set()
    for N in range(1, 6):
        for s in (N, -N):
            for x in roots_mod([-s, 0, 1], m, F, rng):
                if gcd(x, m) == 1 and 1 <= x < m: S.add(x)
    R = set()
    for h in divisors(F):
        if h > 231: break
        for Z in (1, -1, 2, -2):
            if abs(Z) == 2 and h > 159: continue
            for a in range(h):
                x = (Z + a * (m // h)) % m
                if 1 <= x < m and gcd(x, m) == 1: R.add(x)
    allc = S | R
    nref = sum(1 for x in allc if tags(m, x)[1])
    return len(allc), nref, len(S), len(R), F

def main():
    rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2])
    ms = [int(a) for a in sys.argv[3:]]
    tot = []
    for m in ms:
        c, nr, s, r, F = count(m, rng)
        print('FIXED m=%d head=%d ref=%d S=%d R=%d F=%s' % (m, c, nr, s, r, F))
    for _ in range(n):
        m = rng.randrange(16_000_000, 10**9)
        c, nr, s, r, F = count(m, rng)
        ok = (m % 5 != 0) and (m % 4 != 2)
        tot.append((c, nr, ok, m))
        print('RAND m=%d head=%d ref=%d S=%d R=%d open_shape=%s F=%s' % (m, c, nr, s, r, ok, F))
    if tot:
        hs = [t[0] for t in tot]; rs = [t[1] for t in tot]
        ho = [t[0] for t in tot if t[2]]
        print('random moduli %d: headline mean %.1f median %d max %d; refined mean %.1f; open-shape (5 !| m, m != 2 mod 4) %d, headline mean %.1f'
              % (len(hs), sum(hs) / len(hs), sorted(hs)[len(hs) // 2], max(hs), sum(rs) / len(rs), len(ho), sum(ho) / max(1, len(ho))))

main()
