#!/bin/bash
# run_gap.sh NAME q1 q2 ...: level-5 exact counts (tree5 mode F, K = 6) for b = 2q, one output file per q, smallest
# first, resumable (a q whose out_<q>.txt ends with a DONE line is skipped). One line per finished q in progress_NAME.txt;
# marker done.NAME at the end.
cd ~/research/p1t-gap || exit 1
name=$1; shift
for q in "$@"; do
  if [ -f out_$q.txt ] && grep -q '^DONE' out_$q.txt; then continue; fi
  t0=$(date -u +%s)
  nice -n 19 ./tree5 F 6 $((2*q)) > out_$q.txt.part 2>&1
  rc=$?
  t1=$(date -u +%s)
  echo "DONE rc=$rc wall_s=$((t1-t0)) finished=$(date -u +%FT%TZ)" >> out_$q.txt.part
  mv out_$q.txt.part out_$q.txt
  line=$(grep '^b=' out_$q.txt | sed 's/ | L5fam.*//')
  echo "q=$q $line wall_s=$((t1-t0)) rc=$rc $(date -u +%FT%TZ)" >> progress_$name.txt
done
date -u +%FT%TZ > done.$name
