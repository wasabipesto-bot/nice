#!/bin/sh
# run.sh -- all runs of ol for EX/Q-FOURFOLD.md; one process at a time, sequential. Output: out_struct.txt, out_search.txt
B=./ol
: > out_struct.txt
for cfg in "5 5 1 1 1" "5 5 2 1 1" "5 5 1 2 1" "5 5 2 2 1" "5 5 3 1 1" "5 5 1 1 2" \
           "5 6 1 1 1" "5 6 2 1 1" "5 6 3 1 1" "5 6 2 2 1" "5 6 1 3 1" \
           "5 7 1 1 1" "5 7 3 1 1" "5 7 5 1 1" "5 7 2 3 1" \
           "7 5 1 1 1" "7 5 2 1 1" "7 5 3 1 1" "7 5 1 2 1" \
           "7 6 1 1 1" "7 6 2 1 1" "7 6 3 1 1" \
           "11 4 1 1 1" "11 4 2 1 1"; do
  for m in 1 2 3 4 5 6 8; do $B $cfg $m 1 0 >> out_struct.txt; done
  set -- $cfg
  W=$(( $3 + $4 + 1 + $5 ))
  if [ $(( $1 == 5 && W <= 5 || $1 == 7 && W <= 4 )) -eq 1 ]; then $B $cfg 7 1 0 >> out_struct.txt; fi
done
: > out_search.txt
for cfg in "5 5 1 1 1" "5 5 2 1 1" "5 5 1 2 1" "5 6 2 1 1" "7 5 1 1 1"; do
  for m in 2 4; do $B $cfg $m 7 1500 >> out_search.txt; done
done
echo done >> out_search.txt
