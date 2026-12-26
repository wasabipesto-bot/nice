#!/bin/sh
# Theorem S2' tests on the M4: two chains, at most two programs at a time, one alarm each.
cc -O2 -o s2p16 s2p16.c -lm || exit 1
run() { perl -e '$t=shift; alarm $t; exec @ARGV' "$@" & p=$!; echo "$p $*" >> runA.pids; wait $p; echo "$* exit $?" >> runA.log; }
chain1() { for a in "2 5" "3 3" "5 2" "7 2" "2 6" "3 4" "5 3" "11 2"; do set -- $a; run 900 ./s2p16 $1 $2 > s2_$1_$2.out 2>&1; done; }
chain2() { for a in "13 2" "7 3" "5 4" "17 2" "19 2" "23 2"; do set -- $a; run 900 ./s2p16 $1 $2 > s2_$1_$2.out 2>&1; done; }
chain1 &
chain2 &
wait
touch runA.done
