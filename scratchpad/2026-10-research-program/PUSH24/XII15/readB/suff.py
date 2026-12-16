# reading B: how sharp is (S+)? count the digits in each of the 15 classes and how many have a long end.
import sys, subprocess
sys.path.insert(0, '.')
from classify import sols, CLASSES
from math import gcd
from collections import defaultdict

def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

bases = []
for G in (3, 4, 7, 8, 9, 2, 5, 6, 12, 16, 27):
    P = 100003 // G * 1 + 1
    while not isprime(P): P += 1
    bases.append(G * P)
bases += [2 ** 18, 3 ** 11, 2 ** 6 * 3 ** 7, 720720 // 5 * 3]
tot = defaultdict(lambda: [0, 0])
for m in bases:
    h = -(-m // 10)
    mem = defaultdict(list)
    for x in range(1, m):
        g = gcd(x * x, m)
        if g < 2 or g > 9: continue
        cl = {(g, Q, t) for (Q, t, _) in sols(x, m, g)} & CLASSES
        if cl: mem[min(cl)].append(x)
    line = []
    for c, xs in sorted(mem.items()):
        out = subprocess.run(['./ends', str(m), '-x'] + [str(x) for x in xs], capture_output=True, text=True).stdout.split('\n')
        nl = 0
        for l in out:
            if not l: continue
            d = dict(t.split('=') for t in l.split())
            if int(d['J']) >= h or int(d['K']) >= h: nl += 1
        tot[c][0] += len(xs); tot[c][1] += nl
        line.append('%s:%d/%d' % (c, nl, len(xs)))
    print(m, ' '.join(line), flush=True)
print('totals (long/members):')
for c in sorted(tot): print('  ', c, tot[c][1], '/', tot[c][0])
