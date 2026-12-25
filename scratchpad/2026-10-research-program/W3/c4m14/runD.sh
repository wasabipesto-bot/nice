#!/bin/sh
# Brute-force cross-check of prof14 at tiny sets (one program at a time), then the summary table.
cc -O2 -o bf14 bf14.c || exit 1
cc -O2 -o prof14 prof14.c -lm || exit 1
run() { perl -e '$t=shift; alarm $t; exec @ARGV' "$@" & p=$!; echo "$p $*" >> runD.pids; wait $p; echo "$* exit $?" >> runD.log; }
for a in "2 3" "3 2" "2 4" "4 2" "7 1" "13 1"; do
  set -- $a
  run 300 ./bf14 $1 $2 > bf_$1_$2.out 2>&1
  run 60 ./prof14 $1 $2 > tiny_$1_$2.out 2>&1
done
sh table.sh > table.md 2>&1
touch runD.done
