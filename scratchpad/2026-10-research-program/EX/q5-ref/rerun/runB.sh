#!/bin/sh
# rerun referee, stage B: alternating maximisation (40 sweeps) from the best starts of each family, incl. a non-equivalent
# two-frequency start; fit of the final factors to the start factors per free position
cd ~/claude/exq-q5ref/rerun
date -u
F='^  sweep [0-9]* '
./ref2 29 alt 3 1 beta:0.53571804 40 | grep -v "$F"
./ref2 29 alt 3 1 b2:0.25:0.5357142857 40 | grep -v "$F"
./ref2 29 alt 2,3 1,1 tw15 40 | grep -v "$F"
./ref2 29 alt 2,3 1,1 beta:0.53572777 40 | grep -v "$F"
./ref2 29 alt 3,2 14,4 tw10 40 | grep -v "$F"
./ref2 37:samp:6000000:37 alt 4 31 tw21 40 | grep -v "$F"
./ref2 37:samp:6000000:37 alt 4 31 b2:0.25:0.5833333333 40 | grep -v "$F"
./ref2 37:samp:6000000:37 alt 3,4 1,1 tw21 40 | grep -v "$F"
date -u
