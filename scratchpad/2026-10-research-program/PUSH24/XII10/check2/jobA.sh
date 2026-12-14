#!/bin/sh
# check2 job A (eventeo): the bridge re-checked with own lists, own witness check, own exact ends
cd ~/research/xii10check/mine || exit 1
date -u
python3 -I mylists.py c41 1777778 4775437 > c41.lists
wc -l < c41.lists
date -u
../author/probe run w < c41.lists > c41.w
grep -c '^U' c41.w
grep '^S' c41.w | sort > my.S
cat ../author/br_c41/p_*.out | grep '^S' | sort > author.S
cmp my.S author.S && echo "S lines (n, chk, und, C) identical between own lists and the author's run: $(wc -l < my.S) bases"
python3 -I mycheck.py wit c41.w
date -u
python3 -I - <<'P'
import random
L=[l.split() for l in open('c41.lists')]
idx=list(range(600))+list(range(len(L)-600,len(L)))
rest=[i for i in range(600,len(L)-600)]
random.Random(2026).shuffle(rest)
idx=sorted(set(idx+rest[:3800]))
with open('ends.in','w') as f:
    for i in idx:
        b=int(L[i][0]); M=(b-1)//9
        f.write('%d list %s\n'%(M,' '.join(L[i][2:])))
print('ends sample primes',len(idx))
P
./myends < ends.in > ends.out
grep -c '^D' ends.out; awk '$1=="B"{n++; if($7>0) l++; jm=($5/(9*$2)>jm)?$5/(9*$2):jm; km=($6/(9*$2)>km)?$6/(9*$2):km} END{print "bases",n,"with long digit",l+0,"max J/m",jm,"max K/m",km}' ends.out
date -u
