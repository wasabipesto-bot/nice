#!/bin/sh
# ap13 on the M4: sets with B <= 169, sequential, one alarm each.
cc -O2 -o ap13 ap13.c -lm || exit 1
for a in "7 1" "13 1" "21 1" "30 1" "5 2" "6 2" "7 2" "10 2" "12 2" "13 2" "3 3" "4 3" "5 3" "2 6"; do
  set -- $a
  perl -e '$t=shift; alarm $t; exec @ARGV' 60 ./ap13 $1 $2 > ap_$1_$2.out &
  echo "$! ap13 $1 $2" >> runAP.pids
  wait $!
done
touch runAP.done
