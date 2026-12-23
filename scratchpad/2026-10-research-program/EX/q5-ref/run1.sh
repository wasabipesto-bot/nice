#!/bin/sh
# referee run 1, b = 29: plain values, alternating max from ones, twist adversary (R), single-position exact optima
cd ~/claude/exq-q5ref
date -u
for i in 1 2 3 4 5; do for c in 1 6 16 20; do ./ref 29 plain $i $c | tail -1; done; done
./ref 29 plain 2,3 1,1 | tail -1
./ref 29 plain 2,3 19,4 | tail -1
./ref 29 plain 3,2 14,4 | tail -1
./ref 29 plain 1,5 10,23 | tail -1
./ref 29 alt 3,2 14,4 one 40
./ref 29 alt 1,5 10,23 one 40
./ref 29 twist 3 1
./ref 29 twist 3,2 14,4
./ref 29 twist 1,5 10,23
./ref 29 single 3 1
./ref 29 single 3,2 14,4
date -u
