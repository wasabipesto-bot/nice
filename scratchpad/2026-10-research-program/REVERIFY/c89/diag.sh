#!/bin/bash
# DIAG windows (exact path on every candidate) around published roots/hits and at range ends.
# Output: one block per window; any MISMATCH aborts with nonzero rc.
set -e
cd ~/research/recount89
W=200000
win() { # bin n_center step
  local s=$(( $2 - (W/2) * $3 )); echo "== $1 center $2"; nice -n 15 ./$1 $s $W $3 | grep -E '^(S|D|R|X)'; }
for b in "24 8 23" "26 9 25" "30 10 29"; do set -- $b
  for n in $(awk '$2==0' published/roots_b$1.txt | sed -n '1p;$p' | cut -d' ' -f1) $(awk '$2==1' published/roots_b$1.txt | sed -n '1p;$p' | cut -d' ' -f1); do win pb${1}d $n $3; done
done
for b in "27 26" "28 27" "30 29"; do set -- $b
  for n in $(awk '$2==0' published/hits_b$1.txt | sed -n '1p;$p' | cut -d' ' -f1) $(awk '$2==1' published/hits_b$1.txt | sed -n '1p' | cut -d' ' -f1) $(awk '$2==2' published/hits_b$1.txt | sed -n '1p' | cut -d' ' -f1); do win cube${1}d $n $2; done
done
# range ends (start and end of each published range, first class)
echo "== pb24d ends"; nice -n 15 ./pb24d 22469029418 $W 23 | grep -E '^(S|D)'; nice -n 15 ./pb24d $((110075314175 - 23*W)) $W 23 | grep -E '^(S|D)' || true
echo "== cube27d end"; nice -n 15 ./cube27d $((7625597484986 - 26*W)) $W 26 | grep -E '^(S|D)' || true
echo "== cube30d end"; nice -n 15 ./cube30d $((590489999999999 - 29*W)) $W 29 | grep -E '^(S|D)' || true
echo DIAG-DONE
