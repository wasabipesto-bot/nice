#!/bin/bash
# run2 v1 timing on x86 (eventeo): per base, interleaved, one thread: bridge run (unmodified), c12x run (v1,
# high-side check on every digit), c12x fast with C12X_CHKSTEP=16 (v0's sampling).  User CPU seconds.
cd ~/research/c12x
TIMEFORMAT='%U'
echo "# b bridge c12x_run c12x_fast16  ($(date -u))" > timing_x86.log
for b in $(cat sample48_bases.txt) 1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938; do
  t1=$( { time ./bridge run $b $((b+1)) > tb_$b.out; } 2>&1 )
  t2=$( { time ./c12x run $b $b > tr_$b.out; } 2>&1 )
  t3=$( { time C12X_CHKSTEP=16 ./c12x fast $b $b > tf_$b.out; } 2>&1 )
  echo "$b $t1 $t2 $t3" >> timing_x86.log
done
date -u >> timing_x86.log; echo "all done" >> timing_x86.log
