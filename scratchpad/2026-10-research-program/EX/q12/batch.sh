#!/bin/sh
# Q12 batch: for each cell "b L D NR IT": structured families, adversary (real), adversary (null), ablation of both bests.
# Cell field 6 (default 1): 0 skips the ablation of the null best (cost).
# Sequential, one process at a time, nice 19. Usage: sh batch.sh TAG "cell1" "cell2" ...
TAG=$1; shift
cd "$(dirname "$0")" || exit 1
export UNIMOD=1 DFREQ=10 LR=0.08
date -u > $TAG.start
for cell in "$@"; do
  set -- $cell; b=$1; L=$2; D=$3; NR=$4; IT=$5; ABN=${6:-1}; c=b${b}L${L}D${D}
  echo "=== $c start $(date -u +%H:%M:%S)" >> $TAG.log
  nice -n 19 timeout 7200 ./ctx $b $L $D fams 1 > fams_$c.out 2>&1
  nice -n 19 timeout 14400 ./ctx $b $L $D adv 1 $NR $IT 0 best_${c}_real.txt mf > adv_${c}_real.out 2>&1
  nice -n 19 timeout 14400 ./ctx $b $L $D adv 1 $NR $IT 1 best_${c}_null.txt mf > adv_${c}_null.out 2>&1
  nice -n 19 timeout 3600 ./ctx $b $L $D evalf 1 best_${c}_real.txt 0 > abl_${c}_real.out 2>&1
  [ "$ABN" = 1 ] && nice -n 19 timeout 3600 ./ctx $b $L $D evalf 1 best_${c}_null.txt 1 > abl_${c}_null.out 2>&1
  echo "=== $c done $(date -u +%H:%M:%S)" >> $TAG.log
done
date -u > $TAG.done
