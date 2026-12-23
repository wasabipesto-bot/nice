#!/bin/bash
# run2.sh (M4): T_1..T_3 (T_4 for b <= 80) at every base 3..120, then deeper runs at selected composite bases.
cd ~/claude/w2-p1c
{
for b in $(seq 3 120); do K=3; [ $b -le 80 ] && K=4; timeout 900 nice -n 19 ./ptree $b $K 0 | grep -v class; echo "rc=$? b=$b K=$K"; done
for b in 21 22 24; do timeout 1800 nice -n 19 ./ptree $b 8 0; echo "rc=$? b=$b K=8"; done
for b in 30 33 34 35 36; do timeout 1800 nice -n 19 ./ptree $b 7 0; echo "rc=$? b=$b K=7"; done
for b in 42 44 45 46 48 50; do timeout 1800 nice -n 19 ./ptree $b 6 0; echo "rc=$? b=$b K=6"; done
echo ALLDONE
} > out2.txt 2>&1
