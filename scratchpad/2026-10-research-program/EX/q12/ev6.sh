#!/bin/sh
# Q12 eventeo batch ev6 (protocol change of 19:36 UTC): b = 7, L = 5 cylinder scan (k = 1), set scan (sets of size
# <= 2 at positions 0, 1), pairs of the real best. Sequential, one process at a time, nice 19, ulimit set by caller.
cd "$(dirname "$0")" || exit 1
date -u > ev6.start
export NULLKIND=2
nice -n 19 timeout 7200 ./ctx5 7 5 1 cylscan 1 1 cylbest_b7L5D1.txt > cyl_b7L5D1.out 2>&1
SETMAXSZ=2 SETNPOS=2 nice -n 19 timeout 7200 ./ctx5 7 5 1 setscan 1 setbest_b7L5D1.txt > set_b7L5D1.out 2>&1
nice -n 19 timeout 3600 ./ctx5 7 5 1 pairs 1 best_b7L5D1_real.txt 0 > pairs_b7L5D1_real.out 2>&1
date -u > ev6.done
