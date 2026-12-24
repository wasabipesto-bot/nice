#!/bin/bash
# C4QC: the director's regime (leading digit of x just below b, one common interval zone Z = [b - l, b) for both
# lists, distinctness across both lists), random walk among valid children (tree_test.py), 100 walks each.
cd ~/claude/w3-c4qc
for b in 101 151 199; do
  for f in 70 80 90; do
    l=$((b*f/100))
    timeout 250 nice -n 19 python3 -I tree_test.py $b $l $l 100 1 $((b-l)) $((b-l)) $((b-3)) $((b-1))
  done
done
