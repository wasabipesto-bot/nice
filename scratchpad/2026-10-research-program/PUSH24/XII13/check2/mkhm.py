#!/usr/bin/env python3
"""digits for hm.c: per prime M in [5.4e6, 2e7): the digits with x^3 = +-tau, tau <= 22 (3 !| tau) and random 3 !| x;
keep those satisfying the profile N of Theorem B (r <= 24).  Output 'M x tau'."""
import sys, random, os
sys.dont_write_bytecode = True; sys.path.insert(0, os.getcwd())
import mkdig
N = [2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34]
rng = random.Random(21); out = []
for M in mkdig.primes_sample(int(sys.argv[1]), 5400000, 20000000, 22):
    m = 3 * M; cand = set()
    for t in range(1, 23):
        if t % 3 == 0: continue
        for sg in (1, -1): cand.update(mkdig.class1_digits(M, 1, sg * t))
    for _ in range(6):
        x = rng.randrange(1, m)
        if x % 3 and x % M: cand.add(x)
    for x in sorted(cand):
        x2 = x * x % M
        if all(abs(mkdig.cres(r * x2, M)) >= N[r - 1] for r in range(1, 25)):
            t = mkdig.cres(pow(x, 3, m), m)
            print(M, x, t)
