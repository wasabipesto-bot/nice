#!/usr/bin/env python3
"""XII-8: word list for midseg.   python3 -I mkwords.py pairs.txt words.txt outprefix nparts
For every end-passing pair 'P b a c K J' three splits (u, v), u + v = L = ceil(b/5), u <= K, v <= J:
u = max(1, L - J), u = min(K, L - 1) and the midpoint.  Every word 'W b a c u v not' of words.txt is added.
The words are put in a fixed pseudo-random order (so that a truncated run is a random sample) and dealt
round-robin into nparts files  outprefix.<i>.txt  with lines  b a c u v."""
import sys, hashlib
pairs, words, pre, nparts = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
W = set()
for ln in open(pairs):
    t = ln.split()
    if not t or t[0] != 'P':
        continue
    b, a, c, K, J = map(int, t[1:6])
    L = -(-b // 5)
    ulo, uhi = max(1, L - J), min(K, L - 1)
    assert ulo <= uhi, ln
    for u in {ulo, uhi, (ulo + uhi) // 2}:
        W.add((b, a, c, u, L - u))
for ln in open(words):
    t = ln.split()
    if t and t[0] == 'W':
        W.add(tuple(map(int, t[1:6])))
W = sorted(W, key=lambda w: hashlib.sha256(repr(w).encode()).hexdigest())
fs = [open('%s.%d.txt' % (pre, i), 'w') for i in range(nparts)]
for i, w in enumerate(W):
    fs[i % nparts].write('%d %d %d %d %d\n' % w)
for f in fs:
    f.close()
print('words', len(W))
