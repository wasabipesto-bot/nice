#!/bin/sh
# Composite-base tests on the M4: two chains, at most two programs at a time, one alarm each.
cc -O2 -o t17 t17.c -lm || exit 1
run() { perl -e '$t=shift; alarm $t; exec @ARGV' "$@" & p=$!; echo "$p $*" >> runA.pids; wait $p; echo "$* exit $?" >> runA.log; }
chain1() { for a in "6 2 1" "6 3 1" "10 2 1" "12 2 1" "14 2 1" "15 2 1" "4 3 1" "8 2 1" "9 2 1" "16 2 1" "25 2 0"; do set -- $a; run 900 ./t17 $1 $2 $3 > t_$1_$2.out 2>&1; done; }
chain2() { for a in "30 1 1" "42 1 1" "60 1 1" "66 1 1" "70 1 1" "78 1 1" "105 1 1" "18 2 1" "20 2 1" "21 2 1" "30 2 2"; do set -- $a; run 900 ./t17 $1 $2 $3 > t_$1_$2.out 2>&1; done; }
chain1 &
chain2 &
wait
touch runA.done
