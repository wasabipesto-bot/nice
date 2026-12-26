#!/bin/sh
# PR 166 referee B, run 1: sequential, one process at a time, nice 19.
cd "$(dirname "$0")"
echo "start $(date -u)" > run1.out
python3=/opt/homebrew/bin/python3
nice -n 19 $python3 -I -B t1_selector.py > t1.out 2>&1
nice -n 19 $python3 -I -B t4_local.py > t4.out 2>&1
for a in "2 10 0 400 11" "2 11 0 400 12" "2 12 0 400 13" "3 8 200000 400 14" "6 2 0 400 15" "6 3 0 400 16" "10 2 0 400 17" "10 3 100000 300 18" "12 2 0 400 19" "12 3 100000 300 20" "30 2 20000 300 21 4 548 629" "210 1 0 300 22" "4 4 0 300 23" "3 5 0 300 24"; do
  echo "== win $a" >> run1.out
  nice -n 19 ./win $a >> run1.out 2>&1
done
echo "end $(date -u)" >> run1.out
touch run1.done
