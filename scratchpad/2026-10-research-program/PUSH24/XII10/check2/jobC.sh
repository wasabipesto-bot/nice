#!/bin/sh
# check2 job C (eventeo): counterexample search above M1 = 4,775,437: exact ends of every digit of XII-9's R(m)
cd ~/research/xii10check/mine || exit 1
part=$1
date -u
if [ "$part" = 1 ]; then
python3 -I - > C1.in <<'P'
import sys, random
sys.path.insert(0,'.')
import mylists as L
ps = [p for p in L.sieve(4775437, 4780000)][:170]
r = random.Random(11); pool = L.sieve(4780000, 16161395)
ps += sorted(r.sample(pool, 100))
for p in ps: print(p, 'res')
P
# cross-check of the class enumeration with the author's mkdig (r9old = XII-9's R(m)) on 3 bases
for M in 4775447 4775461 4775489; do
  echo "$M res" | ./myends 1 | awk '$1=="D"{print $3}' | sort -n > cl_mine.$M
  python3 -I ../author/mkdig.py r9old $M | tr ' ' '\n' | tail -n +3 | sort -n > cl_auth.$M
  cmp -s cl_mine.$M cl_auth.$M && echo "class lists agree at $M: $(wc -l < cl_mine.$M) digits" || echo "class lists DIFFER at $M"
done
./myends < C1.in > C1.out
else
python3 -I - > C2.in <<'P'
import sys, random
sys.path.insert(0,'.')
import mylists as L
r = random.Random(12); ps = []
for lo in (16161395, 20000000, 30000000, 45000000, 60000000, 75000000, 90000000):
    for k in range(4):
        n = lo + r.randrange(2000000)
        while not L.is_prime(n): n += 1
        ps.append(n)
for lo in (100000007, 120000000, 150000000, 180000000, 210000000, 240000000):
    n = lo + r.randrange(1000000)
    while not L.is_prime(n): n += 1
    ps.append(n)
for p in sorted(set(ps)): print(p, 'res')
P
./myends < C2.in > C2.out
fi
grep -c '^D' C$part.out
date -u
