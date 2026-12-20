#!/bin/bash
# v3 validation on one machine: $1 = tag, $2 = binary.  selftest (timed), run 101..3000 (sha256), wtest 101..3000,
# run at the 9 test bases (sha256), run at the 3 large word bases.  Writes v3val_TAG.log.
T=$1; X=$2; L=v3val_$T.log; TIMEFORMAT='%U'
date -u > $L
t=$( { time $X selftest > v3self_$T.log 2>&1; } 2>&1 ); echo "selftest exit $? user $t: $(tail -1 v3self_$T.log)" >> $L
$X run 101 3000 > v3run_$T.out; echo "run 101 3000 exit $? sha256 $( (sha256sum v3run_$T.out 2>/dev/null || shasum -a 256 v3run_$T.out) | cut -c1-64)" >> $L
$X wtest 101 3000 > v3wt_$T.out 2>&1; echo "wtest 101 3000 exit $?: $(tail -1 v3wt_$T.out)" >> $L
for b in 1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938 1006425 8000265 15982665; do
  t=$( { time $X run $b $b > v3b_${T}_$b.out; } 2>&1 ); echo "$b exit $? user $t $( (sha256sum v3b_${T}_$b.out 2>/dev/null || shasum -a 256 v3b_${T}_$b.out) | cut -c1-64) $(grep '^W' v3b_${T}_$b.out)" >> $L
done
date -u >> $L; echo "all done" >> $L
