#!/bin/sh
# Q5 second search, b = 37 and 53 (existing 6e6-root samples), |S| = 1, 2; configurations of the first search
cd ~/claude/exq-q5
for cfg in "1 4 1" "1 4 31" "1 1 36" "1 7 19" "2 3,4 1,1" "2 3,4 13,13" "2 1,3 25,18" "2 1,7 35,3"; do
  set -- $cfg; ./opt2 A37.bin $1 $2 $3 5 40 37 best2_b37_k$1_$2.txt; done
for cfg in "1 5 1" "1 5 25" "1 1 30" "1 10 47" "2 5,6 1,1" "2 5,6 49,39" "2 10,7 51,22" "2 1,10 42,30"; do
  set -- $cfg; ./opt2 A53.bin $1 $2 $3 5 40 53 best2_b53_k$1_$2.txt; done
echo ALLDONE
