#!/bin/bash
# bases 26 (check against the published 369), 27 and 28 on ivory, four threads at the lowest priority
cd "$(dirname "$0")" || exit 1
for b in 26 27 28; do
  set -- $(python3 -I bounds.py $b | sed 's/.*nlo=\([0-9]*\) nhi=\([0-9]*\).*/\1 \2/')
  echo "$(date -u +%FT%TZ) base $b start" >> ../runs/progress.txt
  nice -n 19 ./pcube$b "$1" "$2" ../runs/b$b.log 4 30 2>> ../runs/b$b.err
  echo "$(date -u +%FT%TZ) base $b finished rc=$?" >> ../runs/progress.txt
done
