#!/usr/bin/env python3
"""XII-8: the words on which the conclusion of Theorem 3 is tested with exact digits (input of wincol).
   python3 -I mkwin.py pairs.txt fresh89.out outprefix nparts
Three sources, each word in the scope of Theorem 3 (lib8.covered), with the designated segment of least Phi:
  data    every end-passing pair of pairs.txt (b <= 10^6) with cofactor G in {8, 9}, at the splits u = L - J, K and
          the midpoint;
  fresh   every end-passing pair found by the bridge in bases b = G M + 1 > 10^6 (P lines of fresh89.out), same splits;
  random  class pairs that are not end-passing: G in {3, 8, 9}, 8 primes M per G with m in [1.2e6, 3e6], two generic
          pairs and one pair a + c = m per prime, two random splits with w in [theta m, L/2] and both orientations.
Writes outprefix.<i>.txt (lines  b a c u v clo) and outprefix.meta.txt (source, kind, segment, Phi per word)."""
import sys, os, random
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib8 import *

def words():
    out = []
    def add(src, b, a, c, u, v):
        m = b - 1; G, M = cofactor(m); w = min(u, v)
        kind = covered(G, m, a, c, w)
        if kind is None: return False
        name, lo, X, ph = best_segment(b, G, a, c, u, v)
        out.append((src, kind, G, b, a, c, u, v, lo, name, ph)); return True
    for fn, src in ((sys.argv[1], 'data'), (sys.argv[2], 'fresh')):
        for ln in open(fn):
            t = ln.split()
            if not t or t[0] != 'P': continue
            b, a, c, K, J = map(int, t[1:6]); m = b - 1; L = -(-b // 5)
            G, M = cofactor(m)
            if G not in (8, 9): continue
            ulo, uhi = max(1, L - J), min(K, L - 1)
            for u in sorted({ulo, uhi, (ulo + uhi) // 2}): add(src, b, a, c, u, L - u)
    rnd = random.Random(20261214)
    for G in (3, 8, 9):
        got = 0
        while got < 8:
            M = rnd.randrange(1200000 // G, 3000000 // G)
            if not isprime(M): continue
            m = G * M; b = m + 1; L = -(-b // 5)
            if b % 5 == 1: continue
            cd = class_digits(G, M); ds = sorted(cd)
            if len(ds) < 3: continue
            got += 1
            pairs = []
            while len(pairs) < 2:
                a, c = rnd.sample(ds, 2)
                if a + c != m: pairs.append((a, c))
            ex = [a for a in ds if (G, abs(cd[a])) in EXC_M0]
            if ex:
                a = rnd.choice(ex); pairs.append((a, m - a))
            for a, c in pairs:
                th = 0.0885 if (G == 9 and a + c == m) else 0.07
                for _ in range(2):
                    w = rnd.randrange(int(th * m) + 1, L // 2 + 1)
                    u, v = (L - w, w) if rnd.random() < 0.5 else (w, L - w)
                    assert add('random', b, a, c, u, v), (G, b, a, c, u, v)
    return out

if __name__ == '__main__':
    pre, nparts = sys.argv[3], int(sys.argv[4])
    W = words()
    fs = [open('%s.%d.txt' % (pre, i), 'w') for i in range(nparts)]
    meta = open(pre + '.meta.txt', 'w')
    order = sorted(range(len(W)), key=lambda i: (W[i][3] * 7919 + i) % 1000003)      # mix sizes across the parts
    for n, i in enumerate(order):
        src, kind, G, b, a, c, u, v, lo, name, ph = W[i]
        fs[n % nparts].write('%d %d %d %d %d %d\n' % (b, a, c, u, v, lo))
        meta.write('%s %s %d %d %d %d %d %d %d %s %.6f\n' % (src, kind, G, b, a, c, u, v, lo, name, ph))
    for f in fs: f.close()
    meta.close()
    import collections
    cnt = collections.Counter((w[0], w[1], w[2]) for w in W)
    print('words', len(W), dict(cnt))
    print('largest Phi: %.5f' % max(w[10] for w in W))
