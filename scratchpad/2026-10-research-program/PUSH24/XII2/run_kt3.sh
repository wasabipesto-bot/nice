#!/bin/bash
cd /home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2
for r in "12001 20000 g3" "20001 28000 g3" "28001 35000 g3" "35001 42000 g3" "42001 48000 g3" "48001 54000 g3" "54001 60000 g3" "12001 17000 g4" "17001 21000 g4" "21001 25000 g4" "25001 28000 g4" "28001 30000 g4"; do
  set -- $r
  nice -n 19 timeout 300 python3 -I kt3.py $1 $2 $3 > kt3_$3_$1_$2.out 2>&1
  echo "$r exit $?" >> kt3_runs.log
done
