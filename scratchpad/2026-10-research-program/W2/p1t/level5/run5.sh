#!/bin/bash
# run5.sh (W2/P1T level 5): exact class tallies to depth 6 (levels i <= 5) for b = 38, 46, 58, 62 and to depth 7
# (levels i <= 6) for b = 34, with the first assignment's mtree.c. One process at a time, nice 19.
cd ~/claude/w2-p1t/level5
cp ../mtree.c . && cc -O2 -o mtree mtree.c || exit 1
for b in 38 46 58 62; do timeout 1200 nice -n 19 ./mtree $b 6 > d6_$b.txt; done
timeout 1200 nice -n 19 ./mtree 34 7 > d7_34.txt
echo finished > run5.done
