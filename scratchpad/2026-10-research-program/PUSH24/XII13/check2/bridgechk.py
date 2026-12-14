#!/usr/bin/env python3
"""bridgechk.py: (a) own count of primes in [10819336, 44184955); (b) for a sample of primes: own digit list
(x^3 = +-tau mod 3M, tau <= 22 below its threshold, without 1, 2, m-1, m-2) against the author's mkdig3b.digits;
writes 'M x tag' lines of own digits to stdout for myends.   usage: bridgechk.py NSAMPLE SEED"""
import sys, random, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.getcwd())
from mkdig import cbrts
LO, HI = 10819336, 44184955
# thresholds as stated in PROOF.md Theorem R(c)
THR = {1: 13462067, 2: 15909335, 4: 23376453, 5: 28974204, 7: 37509678, 8: 40438505, 10: 44184955,
       11: 40292185, 13: 27908346, 14: 23825265, 16: 18214206, 17: 16286252, 19: 13562574, 20: 12610727, 22: 11272682}
# own sieve (odd-only, segmented by simple bytearray)
N = HI
s = bytearray([1]) * (N // 2)  # index i <-> 2i+1
s[0] = 0
i = 3
while i * i < N:
    if s[i // 2]: s[i * i // 2::i] = bytearray(len(range(i * i // 2, N // 2, i)))
    i += 2
primes = [2 * k + 1 for k in range(LO // 2, N // 2) if s[k] and LO <= 2 * k + 1 < HI]
print('own count of primes in [%d, %d): %d' % (LO, HI, len(primes)), file=sys.stderr)
ns, seed = int(sys.argv[1]), int(sys.argv[2])
rng = random.Random(seed)
samp = primes[:1000] + primes[-1000:] + rng.sample(primes[1000:-1000], ns - 2000)
import mkdig3b_lib as A
bad = 0; nd = 0
for M in sorted(samp):
    m = 3 * M; mine = set()
    for tau, thr in THR.items():
        if M >= thr: continue
        for sg in (1, -1):
            for r in cbrts(sg * tau, M):
                for x in (r, r + M, r + 2 * M):
                    if x % 3 and pow(x, 3, m) == (sg * tau) % m: mine.add(x)
    mine -= {1, 2, m - 1, m - 2}
    theirs = A.digits(M)
    if sorted(mine) != theirs:
        bad += 1
        if bad <= 10: print('MISMATCH', M, sorted(mine), theirs, file=sys.stderr)
    nd += len(mine)
    for x in sorted(mine): print(M, x, 'brO')
print('sample primes %d, own digits %d, mismatches with mkdig3b %d' % (len(samp), nd, bad), file=sys.stderr)
