#!/bin/bash
# run1: second reader of Proposition TV; sequential, one process at a time, nice 19
cd ~/claude/w3-tv-reader
PY=~/claude/line-a/venv/bin/python
date -u > run1.start
for args in "pieces" "both 6 1 5" "both 3 2 10" "both 8 1 5" "both 9 1 5" "both 6 1 6" "both 10 1 5" "formula 14 1 5"; do
  set -- $args
  if [ "$1" = pieces ]; then out=pieces.txt; timeout 1200 nice -n 19 $PY -I -B pieces.py 400 > $out 2>&1
  else out=energy_$1_$2_$3_$4.txt; timeout 3000 nice -n 19 $PY -I -B energy.py "$@" > $out 2>&1; fi
  echo "$args exit=$? $(date -u)" >> run1.log
done
date -u > run1.done
