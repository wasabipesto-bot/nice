#!/bin/bash
# C4Q run D3 (replaces the rest of run D2): window sweeps without w = 0 for b >= 25, lowest then highest w digits,
# 30 s limit per k.
cd ~/claude/w3-c4q
for b in 25 28 29 30; do s=$(( (b+3)/5/2 )); for w in $(seq 1 $((s-1))); do for sd in y x; do timeout 600 nice -n 19 ./frontier2 $b $w lo $sd 0 30; done; done; done > runD3_wlo.out 2> runD3_wlo.err
for b in 17 18 20 22 24 25 28 29 30; do s=$(( (b+3)/5/2 )); for w in $(seq 1 $((s-1))); do for sd in y x; do timeout 600 nice -n 19 ./frontier2 $b $w top $sd 0 30; done; done; done > runD3_wtop.out 2> runD3_wtop.err
date -u > runD3.done
