#!/bin/bash
# sequential measured series, one Lean process at a time
cd ~/research/leanc/scratch-6k
for P in "$@"; do
  ./run.sh C6K/$P > /dev/null
  while ps -p $(cat logs/$P.pid) > /dev/null; do sleep 2; done
  echo "$P $(tail -1 logs/$P.log)" >> logs/series.txt
done
echo "series done $(date -u +%T)" >> logs/series.txt
