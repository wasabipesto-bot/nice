#!/bin/sh
# Q12 batch 5 (19:15 UTC): batch4.sh plus MODE scan (cylinder scan, set scan, disk adversary from the best
# cylinder, pairs; no adversary runs: for cells whose real and null-1 runs exist from batch.sh). Per cell "b L D NR IT K MODE"
#   MODE full : fams, real adversary, null-2 adversary, cylinder scan (k <= K, real + null 2), digit-set
#               indicators at positions 0, 1, top (all sets, real + null 2), disk-valued
#               adversary (UNIMOD=0, 1 restart) started from the best cylinder, ablation + pairs of real best
#   MODE lite : real adversary, null-2 adversary, cylinder scan, pairs (no fams, no ablation: cost)
#   MODE small: null-2 adversary, cylinder scan, pairs of the real best (for cells whose fams/real/null-1 ran in batch.sh)
# Sequential, one process at a time, nice 19. Usage: sh batch4.sh TAG cell ...
TAG=$1; shift
cd "$(dirname "$0")" || exit 1
nice -n 19 cc -O2 -o ctx5 ctx.c -lm 2> cc5.err
export UNIMOD=1 DFREQ=10 LR=0.08 NULLKIND=2
date -u > $TAG.start
for cell in "$@"; do
  set -- $cell; b=$1; L=$2; D=$3; NR=$4; IT=$5; K=$6; MODE=$7; c=b${b}L${L}D${D}
  echo "=== $c $MODE start $(date -u +%H:%M:%S)" >> $TAG.log
  [ "$MODE" = full ] && nice -n 19 timeout 7200 ./ctx5 $b $L $D fams 1 > fams_$c.out 2>&1
  [ "$MODE" != small ] && [ "$MODE" != scan ] && nice -n 19 timeout 14400 ./ctx5 $b $L $D adv 1 $NR $IT 0 best_${c}_real.txt mf > adv_${c}_real.out 2>&1
  [ "$MODE" != scan ] && nice -n 19 timeout 14400 ./ctx5 $b $L $D adv 1 $NR $IT 1 best_${c}_null2.txt mf > adv_${c}_null2.out 2>&1
  nice -n 19 timeout 7200 ./ctx5 $b $L $D cylscan 1 $K cylbest_${c}.txt > cyl_${c}.out 2>&1
  # digit-set scan: all sets at positions 0, 1, top for b <= 5; sets of size <= 2 at positions 0, 1 for b = 7; none for b >= 9
  if [ $b -le 5 ]; then SETMAXSZ=$((b-1)) SETNPOS=3; else SETMAXSZ=2 SETNPOS=2; fi; export SETMAXSZ SETNPOS
  [ $b -le 7 ] && nice -n 19 timeout 7200 ./ctx5 $b $L $D setscan 1 setbest_${c}.txt > set_${c}.out 2>&1
  UNIMOD=0 LR=0.05 nice -n 19 timeout 7200 ./ctx5 $b $L $D adv 1 1 $IT 0 best_${c}_diskcyl.txt cylbest_${c}.txt > adv_${c}_diskcyl.out 2>&1
  [ "$MODE" = full ] && nice -n 19 timeout 3600 ./ctx5 $b $L $D evalf 1 best_${c}_real.txt 0 > abl_${c}_real.out 2>&1
  nice -n 19 timeout 3600 ./ctx5 $b $L $D pairs 1 best_${c}_real.txt 0 > pairs_${c}_real.out 2>&1
  echo "=== $c done $(date -u +%H:%M:%S)" >> $TAG.log
done
date -u > $TAG.done
