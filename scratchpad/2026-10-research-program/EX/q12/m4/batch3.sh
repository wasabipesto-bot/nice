#!/bin/sh
# Q12 batch 3: cylinder scan (all digit patterns on the bottom/top k window positions, real and null 2), then the
# disk-valued (UNIMOD=0) adversary started from the best cylinder. Sequential, one process, nice 19.
# Usage: sh batch3.sh TAG "b L D KMAX IT" ...
TAG=$1; shift
cd "$(dirname "$0")" || exit 1
nice -n 19 cc -O2 -o ctx3 ctx.c -lm 2> cc3.err
date -u > $TAG.start
for cell in "$@"; do
  set -- $cell; b=$1; L=$2; D=$3; K=$4; IT=$5; c=b${b}L${L}D${D}
  echo "=== $c start $(date -u +%H:%M:%S)" >> $TAG.log
  NULLKIND=2 nice -n 19 timeout 7200 ./ctx3 $b $L $D cylscan 1 $K cylbest_${c}.txt > cyl_${c}.out 2>&1
  [ "$IT" -gt 0 ] && NULLKIND=2 UNIMOD=0 DFREQ=10 LR=0.05 nice -n 19 timeout 7200 ./ctx3 $b $L $D adv 1 1 $IT 0 best_${c}_diskcyl.txt cylbest_${c}.txt > adv_${c}_diskcyl.out 2>&1
  echo "=== $c done $(date -u +%H:%M:%S)" >> $TAG.log
done
date -u > $TAG.done
