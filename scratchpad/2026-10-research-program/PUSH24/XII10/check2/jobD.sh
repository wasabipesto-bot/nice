#!/bin/sh
# check2 job D (eventeo): Lemma 8/9 tests; digits just outside the exceptional set of Theorem B
cd ~/research/xii10check/mine || exit 1
date -u
for M in 20011 30011 40009 50021 60013 70001 80021 90001 100003 110017 120011 130003 140009 150001 160001 170003 180001 190027 200003 220009 240007 260003 280001 300007 350003; do
  ./lem9 $M 80 $M
done > lem9.out
date -u
for M in 1777781 2000003 4775447; do LEM8=1 ./lem9 $M 16 $M; done > lem8.out
date -u
./nearfac 30 > nearfac.out
tail -1 nearfac.out
python3 -I near.py 20000000 30 nearfac.out > near.in 2> near.err
tail -2 near.err; wc -l near.in
./myends < near.in > near.out
awk '$1=="B"{n++; if($7>0) l++; jm=($5/(9*$2)>jm)?$5/(9*$2):jm; km=($6/(9*$2)>km)?$6/(9*$2):km} END{print "near bases",n,"long",l+0,"max J/m",jm,"max K/m",km}' near.out
# Lemma 9 at true size on near digits of the three smallest such primes
head -3 near.in | while read M lst xs; do DIGITS=$(echo $xs | tr ' ' ','); DIGITS=$DIGITS ./lem9 $M 40 1; done > lem9near.out
cat lem9near.out
date -u
