#!/bin/bash
# clean sequential rebuild, one Lean process at a time; args Name[:mathlib]
cd ~/research/leanc/scratch-6k
for a in "$@"; do
  P=${a%%:*}; kind=core; [ "$a" != "$P" ] && kind=${a#*:}
  if [ $kind = mathlib ]; then LEANOPTS=" " ./run.sh C6K/$P mathlib > /dev/null; else ./run.sh C6K/$P > /dev/null; fi
  while ps -p $(cat logs/$P.pid) > /dev/null; do sleep 2; done
  echo "$P $(tail -1 logs/$P.log)" >> logs/series2.txt
done
echo "series2 done $(date -u +%T)" >> logs/series2.txt
