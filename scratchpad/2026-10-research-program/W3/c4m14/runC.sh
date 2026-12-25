#!/bin/sh
# Second round on the M4: ask 1 tests (ap14) then larger profile sets in one chain, larger s = 2 profile sets in the other.
# At most two programs at a time; one alarm each.
cc -O2 -o ap14 ap14.c -lm || exit 1
cc -O2 -o prof14 prof14.c -lm || exit 1
run() { perl -e '$t=shift; alarm $t; exec @ARGV' "$@" & p=$!; echo "$p $*" >> runC.pids; wait $p; echo "$* exit $?" >> runC.log; }
chain1() {
  for a in "7 2 40" "11 2 40" "13 2 30" "17 2 20" "5 3 40" "7 3 20" "2 8 20" "3 5 20" "6 2 40" "10 2 30" "12 2 30" "21 2 10"; do
    set -- $a; run 600 ./ap14 $1 $2 $3 > ap_$1_$2.out 2>&1
  done
  run 1500 ./prof14 11 3 > prof_11_3.out 2>&1
  run 1500 ./prof14 7 4 > prof_7_4.out 2>&1
  run 1500 ./prof14 5 5 > prof_5_5.out 2>&1
}
chain2() {
  run 600 ./prof14 29 2 > prof_29_2.out 2>&1
  run 900 ./prof14 31 2 > prof_31_2.out 2>&1
  run 1800 ./prof14 37 2 > prof_37_2.out 2>&1
}
chain1 &
chain2 &
wait
touch runC.done
