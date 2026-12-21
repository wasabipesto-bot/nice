#!/bin/bash
# Checker A batch on the M4: sequential, one process at a time.
cd ~/claude/c6b-check-a
PY="nice -n 19 env PYTHONDONTWRITEBYTECODE=1 /Users/justin/claude/line-a/venv/bin/python -B"
date -u > batch.log
$PY cmp_br.py > cmp_br.txt 2>&1
for k in 21 23 25 27 29; do for w in A2 A1; do
  $PY exact.py $k $w > ex${k}${w}.txt 2>&1; date -u >> batch.log; echo "done $k $w" >> batch.log
done; done
echo ALLDONE >> batch.log
