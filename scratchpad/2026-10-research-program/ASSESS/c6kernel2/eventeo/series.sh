#!/bin/bash
# sequential runs, one Lean process at a time; args Path[:mathlib] ...; stops at the first failure.
# Waits (up to 10 min) while available memory < 6 GB before each run. Results appended to logs/series.txt.
cd ~/research/leanc/scratch-6k2
for a in "$@"; do
  P=${a%%:*}; kind=core; [ "$a" != "$P" ] && kind=${a#*:}; b=$(basename $P)
  for w in $(seq 60); do
    avail=$(free -k | awk '/Mem:/{print $7}'); [ $avail -ge $((6*1024*1024)) ] && break; sleep 10
  done
  if [ $kind = mathlib ]; then LEANOPTS=" " ./run.sh $P mathlib > /dev/null; else ./run.sh $P > /dev/null; fi || { echo "$P not started (memory)" >> logs/series.txt; exit 1; }
  while ps -p $(cat logs/$b.pid) > /dev/null; do sleep 1; done
  echo "$P $(head -1 logs/$b.log | cut -d' ' -f4-7) $(tail -1 logs/$b.log)" >> logs/series.txt
  grep -q "exit 0" logs/$b.log || { echo "series stopped at $P $(date -u +%T)" >> logs/series.txt; exit 1; }
done
echo "series done $(date -u +%T)" >> logs/series.txt
