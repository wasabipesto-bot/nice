#!/bin/sh
# check2 job E (eventeo): Theorem D on real pairs; exceptional digits at 200 random non-listed primes
cd ~/research/xii10check/mine || exit 1
date -u
python3 -I thD.py 4775437 20000000 400
python3 -I thD.py 20000000 60000000 20000
python3 -I thD.py 1777778 4775437 200
python3 -I - > rnd200.txt <<'P'
import sys, random
sys.path.insert(0,'.')
import mylists as L
lst = set(int(l) for l in open('myprimes.txt'))
r = random.Random(77); out = []
while len(out) < 200:
    lo = r.choice([1777778, 10**7, 10**8, 10**9, 10**10])
    n = r.randrange(lo, min(19 * 10**9, 10 * lo))
    while not L.is_prime(n): n += 1
    if n not in lst: out.append(n)
print('\n'.join(map(str, out)))
P
python3 -I mylists.py exc rnd200.txt | awk '{n+=$2} END{print "random non-listed primes:", NR, "exceptional digits found:", n}'
# and 2000 listed primes re-enumerated? (all 25,037 already done in job B)
date -u
