#!/bin/bash
# C4Q run C (frontier2, fixed-k exact search, 120 s limit per k; a '+' marks a time-limited lower bound).
cd ~/claude/w3-c4q
BASES="17 18 20 22 24 25 28 29 30 32 33 34"
for b in $BASES; do for sd in y x; do timeout 1800 nice -n 19 ./frontier2 $b 99 lo $sd 0 120; done; done > runC_full.out 2> runC_full.err
for b in $BASES; do for seed in 1 2 3; do for sd in y x; do timeout 1800 nice -n 19 ./frontier2 $b 99 lo $sd $seed 120; done; done; done > runC_model.out 2> runC_model.err
for b in $BASES; do s=$(( (b+3)/5/2 )); for w in $(seq 0 $s); do for sd in y x; do timeout 1800 nice -n 19 ./frontier2 $b $w lo $sd 0 60; done; done; done > runC_wlo.out 2> runC_wlo.err
for b in $BASES; do s=$(( (b+3)/5/2 )); for w in $(seq 1 $s); do for sd in y x; do timeout 1800 nice -n 19 ./frontier2 $b $w top $sd 0 60; done; done; done > runC_wtop.out 2> runC_wtop.err
date -u > runC.done
