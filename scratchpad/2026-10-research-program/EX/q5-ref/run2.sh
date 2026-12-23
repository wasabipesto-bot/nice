#!/bin/sh
# referee run 2, b = 29: C2 spread (8 permutations), alternating max from the (R)-twist start, two-position adversaries
cd ~/claude/exq-q5ref
date -u
./ref 29 c2 3,2 14,4 8 40
./ref 29 alt 3 1 tw15 40 | grep -v "^  sweep [1-9]$\|^  sweep [1-3][0-9]$"
./ref 29 alt 3,2 14,4 tw10 40 | grep -v "^  sweep [1-9]$\|^  sweep [1-3][0-9]$"
./ref 29 alt 1,5 10,23 tw15 40 | grep -v "^  sweep [1-9]$\|^  sweep [1-3][0-9]$"
./ref 29 alt 1,2,3 1,1,1 tw15 40 | grep -v "^  sweep [1-9]$\|^  sweep [1-3][0-9]$"
./ref 29 pair 3 1 20 22 30
./ref 29 pair 3,2 14,4 19 22 30
./ref 29 pair 3,2 14,4 17 18 30
date -u
