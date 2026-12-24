#!/bin/bash
# C4Q run D1: pinned window, the remaining bases of run C (b = 32 side x, 33, 34), 120 s limit per k.
cd ~/claude/w3-c4q
( timeout 1800 nice -n 19 ./frontier2 32 99 lo x 0 120
  for b in 33 34; do for sd in y x; do timeout 1800 nice -n 19 ./frontier2 $b 99 lo $sd 0 120; done; done ) > runD1_full.out 2> runD1_full.err
date -u > runD1.done
