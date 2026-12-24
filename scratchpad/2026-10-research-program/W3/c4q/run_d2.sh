#!/bin/bash
# C4Q run D2: the independent-window model (seeds 1, 2) and the window sweeps (lowest w and highest w digits),
# bases 17..30, 60 s limit per k.
cd ~/claude/w3-c4q
BASES="17 18 20 22 24 25 28 29 30"
for b in $BASES; do for seed in 1 2; do for sd in y x; do timeout 900 nice -n 19 ./frontier2 $b 99 lo $sd $seed 60; done; done; done > runD2_model.out 2> runD2_model.err
for b in $BASES; do s=$(( (b+3)/5/2 )); for w in $(seq 0 $s); do for sd in y x; do timeout 900 nice -n 19 ./frontier2 $b $w lo $sd 0 60; done; done; done > runD2_wlo.out 2> runD2_wlo.err
for b in $BASES; do s=$(( (b+3)/5/2 )); for w in $(seq 1 $s); do for sd in y x; do timeout 900 nice -n 19 ./frontier2 $b $w top $sd 0 60; done; done; done > runD2_wtop.out 2> runD2_wtop.err
date -u > runD2.done
