#!/bin/bash
# run2 v1: selftest and run output at the 9 test bases, on any machine; argument: tag (m4 or eventeo).
# Writes selftest_TAG.log, xrun_TAG/run_B.out, xcheck_TAG.log (exit code, user CPU s, sha256 of each run output).
T=$1; X=${X:-./c12x}; SKIPSELF=${SKIPSELF:-0}
mkdir -p xrun_$T
date -u > xcheck_$T.log
if [ "$SKIPSELF" = 0 ]; then $X selftest > selftest_$T.log 2>&1; echo "selftest exit $?" >> xcheck_$T.log; fi
TIMEFORMAT='user %U'
for b in 1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938; do
  { time $X run $b $b > xrun_$T/run_$b.out; } 2> xrun_$T/run_$b.time; rc=$?
  h=$( (sha256sum xrun_$T/run_$b.out 2>/dev/null || shasum -a 256 xrun_$T/run_$b.out) | cut -c1-64)
  echo "$b exit $rc $(cat xrun_$T/run_$b.time) $h" >> xcheck_$T.log
done
date -u >> xcheck_$T.log; echo "all done" >> xcheck_$T.log
