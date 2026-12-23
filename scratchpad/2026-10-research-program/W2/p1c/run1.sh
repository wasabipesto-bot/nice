#!/bin/bash
# run1.sh (M4, ~/claude/w2-p1c): composite non-prime-power bases; check mode at small depth, fast mode deeper.
# Sequential, one process, nice -n 19; each run under its own timeout.
cd ~/claude/w2-p1c
B="6 10 12 14 15 18 20 21 22 24 26 28 30 33 34 35 36 38 39 40 42 44 45 46 48 50 51 52 54 55 56 57 58 60 62 63"
{
for b in $B; do K=4; [ $b -le 12 ] && K=$(( b/2 + 1 )); timeout 600 nice -n 19 ./ptree $b $K 1; echo "rc=$? b=$b K=$K check=1"; done
for b in 14 15 18 20; do timeout 900 nice -n 19 ./ptree $b $(( b/2 + 1 )) 0; echo "rc=$? b=$b full check=0"; done
for b in 21 22 24 26 28; do timeout 900 nice -n 19 ./ptree $b 7 0; echo "rc=$? b=$b K=7 check=0"; done
for b in 30 33 34 35 36 38 39 40; do timeout 900 nice -n 19 ./ptree $b 6 0; echo "rc=$? b=$b K=6 check=0"; done
for b in 42 44 45 46 48 50 51 52 54 55 56 57 58 60 62 63; do timeout 900 nice -n 19 ./ptree $b 5 0; echo "rc=$? b=$b K=5 check=0"; done
echo ALLDONE
} > out1.txt 2>&1
