#!/bin/sh
# Ask 2 profile runs on the M4: two sequential chains (at most two programs at a time), one alarm per set.
cc -O2 -o prof14 prof14.c -lm || exit 1
chain() {
  for a in "$@"; do
    set -- $a
    perl -e '$t=shift; alarm $t; exec @ARGV' $3 ./prof14 $1 $2 > prof_$1_$2.out 2>&1 &
    echo "$! prof14 $1 $2 alarm $3" >> runA.pids
    wait $!
    echo "prof14 $1 $2 exit $?" >> runA.log
  done
}
chain "7 2 300" "11 2 600" "13 2 900" "17 2 1500" "19 2 2400" &
chain "5 3 300" "7 3 1200" "5 4 1500" "23 2 2400" &
wait
touch runA.done
