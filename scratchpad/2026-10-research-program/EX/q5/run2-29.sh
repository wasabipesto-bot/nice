#!/bin/sh
# Q5 second search, b = 29 (exhaustive A_29), one process at a time; configurations of the first search (main29.out)
cd ~/claude/exq-q5
for cfg in "1 3 1" "1 3 20" "1 1 6" "1 5 16" \
           "2 2,3 1,1" "2 2,3 19,4" "2 3,2 14,4" "2 1,5 10,23" \
           "3 2,3,4 1,1,1" "3 2,3,4 12,2,3" "3 4,1,3 24,2,4" "3 1,5,2 15,6,19"; do
  set -- $cfg
  ./opt2 A29.bin $1 $2 $3 5 40 29 best2_b29_k$1_$2.txt
done
for cfg in "4 1,2,3,4 1,1,1,1" "4 1,2,3,4 3,24,18,25" "4 3,2,1,5 18,14,24,23" "4 1,5,2,3 15,20,24,9"; do
  set -- $cfg
  ./opt2 A29.bin $1 $2 $3 0 40 29 best2_b29_k$1_$2.txt
done
echo ALLDONE
