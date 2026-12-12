#!/bin/bash
# sequential 300-second runs until enum_101_30001.out reaches b = 30001
cd "$(dirname "$0")"
OUT=enum_101_30001.out
for i in $(seq 1 60); do
  last=$(grep '^B ' $OUT 2>/dev/null | tail -1 | awk '{print $2}')
  if [ "$last" = "30001" ]; then break; fi
  nice -n 19 timeout 300 python3 -I enum.py 101 30001 $OUT 280 >> enum_runs.log 2>&1
  date -u >> enum_runs.log
done
