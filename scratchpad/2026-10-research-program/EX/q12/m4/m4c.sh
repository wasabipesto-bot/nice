#!/bin/sh
# Q12 M4 batch m4c (19:28 UTC): first the extra runs that test the period-3 plateau of the edge class at b = 3
# (L = 12 scans) and the generic floor at b = 3, L = 11 (one random start, real and null 2, seed 2); then the scans
# for the early cells, the remaining lite cells, and the disk adversary + pairs for b = 3, L = 11 (cut from m4b).
# Sequential, one process at a time, nice 19.
cd "$(dirname "$0")" || exit 1
nice -n 19 cc -O2 -o ctx5 ctx.c -lm 2> cc5.err
echo "=== extras start $(date -u +%H:%M:%S)" >> m4c.log
export NULLKIND=2 UNIMOD=1 DFREQ=10 LR=0.08
nice -n 19 timeout 3600 ./ctx5 3 12 1 cylscan 1 1 cylbest_b3L12D1.txt > cyl_b3L12D1.out 2>&1
SETMAXSZ=2 SETNPOS=2 nice -n 19 timeout 3600 ./ctx5 3 12 1 setscan 1 setbest_b3L12D1.txt > set_b3L12D1.out 2>&1
nice -n 19 timeout 3600 ./ctx5 3 11 1 adv 2 1 150 0 best_b3L11D1_realR.txt > adv_b3L11D1_realR.out 2>&1
nice -n 19 timeout 3600 ./ctx5 3 11 1 adv 2 1 150 1 best_b3L11D1_null2R.txt > adv_b3L11D1_null2R.out 2>&1
echo "=== extras done $(date -u +%H:%M:%S)" >> m4c.log
sh batch5.sh m4c "3 5 1 8 300 2 scan" "3 6 1 8 300 2 scan" "3 7 1 8 300 2 scan" "3 8 1 6 300 2 scan" "3 9 1 4 300 2 scan" \
  "5 4 1 8 300 2 scan" "5 5 1 4 300 2 scan" "3 5 2 8 300 2 scan" "3 6 2 6 300 2 scan" \
  "5 6 1 2 200 2 lite" "9 4 1 2 120 1 lite" "3 7 2 2 200 2 lite" "3 11 1 1 200 2 scan"
date -u > m4c.done
