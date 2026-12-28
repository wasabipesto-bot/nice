#!/bin/bash
# batch 1: identities and exact counts at small splits, one process at a time
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
W=1/25,1/10,1/5,1/3
for pq in "5 2" "5 4" "3 10" "5 6" "2 15" "5 8" "3 20" "5 12" "5 14" "2 35" "2 65" "7 10"; do
  nice -n 19 $PY -I -B b212.py ident $pq
done
for pq in "5 2" "5 4" "3 10" "5 6" "2 15" "5 8" "3 20" "5 12" "5 14" "2 35" "2 65" "7 10" "5 16" "3 40" "5 18"; do
  nice -n 19 $PY -I -B b212.py counts $pq $W
done
for pq in "11 10" "13 10" "11 20"; do
  nice -n 19 $PY -I -B b212.py counts $pq $W 400000
done
echo MARK-RUN1-END
