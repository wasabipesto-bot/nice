#!/bin/bash
# C4Q run A: pinned window (w = s), complete lists, bases 21..36, both enumeration sides; then w sweep.
cd ~/claude/w3-c4q
for b in $(seq 21 36); do
  for side in y x; do timeout 1200 nice -n 19 ./frontier $b 99 lo $side; done
done > runA_full.out 2> runA_full.err
for b in 17 18 20 22 24 25 28 29 30 32 33 34; do
  s=$(( (b+3)/5/2 ))
  for w in $(seq 1 $s); do timeout 1200 nice -n 19 ./frontier $b $w lo y; done
done > runA_wsweep.out 2> runA_wsweep.err
date -u > runA.done
