#!/bin/bash
# one process at a time, niced
for P in 2000003 2000029 2000081; do
 for cs in 31 26 22; do
  for sg in 1 -1; do
   i=0
   for ce in low high; do for se in low high; do
     i=$((i+1)); if [ $((i%2)) = 1 ]; then o=hshort; s=-1; else o=lshort; s=1; fi
     timeout 120 python3 -I large.py $P $cs $sg $ce $se $s $o
   done; done
  done
 done
done
