#!/bin/sh
# Q12 batch 2 (protocol change of 18:33 UTC): null 2 (one random base value per n, shared by all pairs), same
# adversary settings as the real run of the cell, and the per-pair/kappa structure of the real best ("pairs").
# Sequential, one process at a time, nice 19. Usage: sh batch2.sh TAG "b L D NR IT" ...
TAG=$1; shift
cd "$(dirname "$0")" || exit 1
nice -n 19 cc -O2 -o ctx2 ctx.c -lm 2> cc2.err
export UNIMOD=1 DFREQ=10 LR=0.08
date -u > $TAG.start
for cell in "$@"; do
  set -- $cell; b=$1; L=$2; D=$3; NR=$4; IT=$5; c=b${b}L${L}D${D}
  echo "=== $c start $(date -u +%H:%M:%S)" >> $TAG.log
  NULLKIND=2 nice -n 19 timeout 14400 ./ctx2 $b $L $D adv 1 $NR $IT 1 best_${c}_null2.txt mf > adv_${c}_null2.out 2>&1
  [ -f best_${c}_real.txt ] && nice -n 19 timeout 3600 ./ctx2 $b $L $D pairs 1 best_${c}_real.txt 0 > pairs_${c}_real.out 2>&1
  echo "=== $c done $(date -u +%H:%M:%S)" >> $TAG.log
done
date -u > $TAG.done
