#!/bin/bash
# run4.sh: per-node step test at composite bases (depth <= 4), then b=31 to k=7. Sequential, nice -n 15.
cd ~/research/agenda-check-b
{
for b in 4 6 8 9 10 12 14 15 16 18 20 21 22 24 25 26 27 28 30 32 33 34 35 36 39 40 45 49 64; do
  K=5; [ $b -le 8 ] && K=$(( b/2 )); [ $b -ge 33 ] && K=4
  timeout 200 nice -n 15 ./tree2 $b $K 0 | grep -E "depth|k=1 "; echo "rc=$? b=$b K=$K"
done
for b in 13 17 29 37; do timeout 200 nice -n 15 ./tree2 $b 5 0 | grep -E "depth"; echo "rc=$? b=$b prime K=5"; done
s=$(date +%s); timeout 540 nice -n 15 ./tree2 31 7 0; echo "rc=$? b=31 K=7 secs=$(( $(date +%s)-s ))"
echo ALLDONE
} > out_pernode.txt 2>&1
