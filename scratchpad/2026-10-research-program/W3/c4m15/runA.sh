#!/bin/sh
# (PC) tests on the M4: two chains, at most two programs at a time, one alarm each.
cc -O2 -o pc15 pc15.c -lm || exit 1
run() { perl -e '$t=shift; alarm $t; exec @ARGV' "$@" & p=$!; echo "$p $*" >> runA.pids; wait $p; echo "$* exit $?" >> runA.log; }
chain1() { for a in "7 2" "11 2" "13 2" "17 2" "5 3" "7 3" "31 1" "61 1" "3 4" "2 8"; do set -- $a; run 900 ./pc15 $1 $2 > pc_$1_$2.out 2>&1; done; }
chain2() { for a in "6 2" "10 2" "12 2" "21 2" "24 2" "4 3" "6 3" "30 1" "60 1" "19 2"; do set -- $a; run 900 ./pc15 $1 $2 > pc_$1_$2.out 2>&1; done; }
chain1 &
chain2 &
wait
touch runA.done
