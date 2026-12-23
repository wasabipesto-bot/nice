#!/bin/sh
# Referee of Q12: set scans (b=3 L=5,6,8,11; b=5 L=5), stored families (b=7 L=4 disk; b=5 L=6 generic real and null-2). nice 19, sequential.
cd ~/claude/ex-q12-ref || exit 1
date -u > batch.start
: > ev.out
for c in "3 5 1" "3 6 1" "3 8 1" "5 5 1" "3 11 1"; do set -- $c; nice -n 19 timeout 1500 ./ev12 $1 $2 $3 set >> ev.out 2>&1; done
nice -n 19 timeout 900 ./ev12 7 4 1 file best_b7L4D1_diskcyl.txt >> ev.out 2>&1
nice -n 19 timeout 900 ./ev12 5 6 1 file best_b5L6D1_real.txt 778 >> ev.out 2>&1
nice -n 19 timeout 900 ./ev12 5 6 1 file best_b5L6D1_null2.txt 778 >> ev.out 2>&1
date -u > batch.done
