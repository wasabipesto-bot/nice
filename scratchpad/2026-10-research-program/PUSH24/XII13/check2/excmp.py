#!/usr/bin/env python3
"""excmp.py X.dig NS SEED: own enumeration (mkdig.py exc) of the P*-violators for NS primes of Computation X's list and
200 primes >= M3 not in it; compare with the author's digit list."""
import sys, random, os, subprocess
sys.dont_write_bytecode = True; sys.path.insert(0, os.getcwd())
import mkdig
MLOW = int(os.environ.get('MLOW', '44184955'))
if os.environ.get('L49'): mkdig.L32 = [(1, t) for t in range(1, 51) if t % 3] + [(2, t) for t in (1, 5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 35, 37, 41, 43)]
auth = {}
for line in open(sys.argv[1]):
    f = list(map(int, line.split())); auth[(f[0] - 1) // 3] = set(f[2:])
rng = random.Random(int(sys.argv[3]))
ps = sorted(auth)
samp = ps[:300] + ps[-200:] + rng.sample(ps[300:-200], int(sys.argv[2]) - 500)
none = []
while len(none) < 200:
    M = rng.choice([rng.randrange(MLOW, 3 * MLOW), rng.randrange(10 ** 8, 10 ** 10)])
    while not mkdig.isprime(M): M += 1
    if M not in auth and M not in none: none.append(M)
pstar = [int(v) for v in open('pstar.txt').read().split()]
bad = 0; nd = 0; nviol_none = 0
for M in samp + none:
    m = 3 * M; mine = set()
    for q0, t in mkdig.L32:
        for sg in (1, -1):
            for x in mkdig.class1_digits(M, q0, sg * t):
                if x in (1, 2, m - 1, m - 2): continue
                x2 = x * x % M
                if any(abs(mkdig.cres(r * x2, M)) < pstar[r - 1] for r in range(1, 61)): mine.add(x)
    ref = auth.get(M, set())
    if mine != ref:
        bad += 1
        if bad <= 10: print('MISMATCH', M, sorted(mine), sorted(ref))
    if M in auth: nd += len(mine)
    else: nviol_none += len(mine)
print('listed primes checked %d (digits %d), unlisted primes checked %d (violators found %d), mismatches %d' % (len(samp), nd, len(none), nviol_none, bad))
