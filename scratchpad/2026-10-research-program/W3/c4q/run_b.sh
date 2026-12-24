#!/bin/bash
# C4Q run B: the independent-window model (seeds 1..3) at the pinned width, side y; then the top-w sweep.
cd ~/claude/w3-c4q
for b in 17 18 20 22 24 25 28 29 30 32 33 34; do
  for seed in 1 2 3; do timeout 1200 nice -n 19 ./frontier_m $b 99 lo y $seed; done
done > runB_model.out 2> runB_model.err
for b in 17 18 20 22 24 25 28 29 30 32 33 34; do
  s=$(( (b+3)/5/2 ))
  for w in $(seq 1 $s); do timeout 1200 nice -n 19 ./frontier_m $b $w top y; done
done > runB_top.out 2> runB_top.err
date -u > runB.done
