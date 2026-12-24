#!/bin/bash
# C4QC: one-step counts at b = 100, 200, three mantissa ranges, half/half zones, depth 6, 200 nodes each.
cd ~/claude/w3-c4qc
for b in 100 200; do
  h=$((b/2))
  for cr in "2 5" "$((b/4)) $((b/3))" "$((b*7/10)) $((b*77/100))"; do
    set -- $cr
    timeout 120 nice -n 19 python3 -I onestep_test.py $b $h $h 0 $h $1 $2 6 200 1
  done
done
