#!/bin/sh
# run2 v1 wider validation: stest (every digit's sieve decision vs exact end) on a list "b1:b2:num:den ..." ; tag = $1.
cd ~/claude/c12-run2
T=$1; shift
date -u > stest_wide_$T.log
for t in "$@"; do
  IFS=: read b1 b2 n d <<E
$t
E
  ./c12x stest $b1 $b2 $n $d >> stest_wide_$T.log 2>&1; echo "exit $?" >> stest_wide_$T.log
done
date -u >> stest_wide_$T.log; echo "all done" >> stest_wide_$T.log
