#!/bin/sh
# rerun referee, stage A: exact twist-family scans (hist) per configuration; b = 29 exhaustive, b = 37 own 6e6 sample
cd ~/claude/exq-q5ref/rerun
date -u
for cfg in "3 1" "3 20" "1 6" "5 16" "2,3 1,1" "3,2 14,4" "2,3 19,4" "1,5 10,23" "2,3,4 1,1,1"; do set -- $cfg; ./ref2 29 hist $1 $2 | tail -5; done
for cfg in "4 31" "4 1" "7 19" "3,4 1,1" "1,7 35,3"; do set -- $cfg; ./ref2 37:samp:6000000:37 hist $1 $2 | tail -5; done
./ref2 37:samp:6000000:37 twist 4 31 | sort -k5 -g | tail -1
date -u
