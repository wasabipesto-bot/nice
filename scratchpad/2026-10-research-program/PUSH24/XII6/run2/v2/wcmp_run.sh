#!/bin/bash
# run2 v2 (c): c12x run (v2) on a list of bases, one process; arguments: list file, tag.  Times in wcmp_TAG.log.
cd ~/research/c12x
TIMEFORMAT='%U'
: > wcmp_$2.log; mkdir -p wcmp_out
for b in $(cat $1); do
  t=$( { time ./c12x_v2 run $b $b > wcmp_out/$b.out; } 2>&1 ); rc=$?
  echo "$b exit $rc user $t W $(grep -c '^W' wcmp_out/$b.out)" >> wcmp_$2.log
done
date -u >> wcmp_$2.log; echo "all done" >> wcmp_$2.log
