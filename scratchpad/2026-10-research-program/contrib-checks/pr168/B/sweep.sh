#!/bin/sh
# Sequential sweep (one process at a time), nice 19.  Output sweep.out, marker sweep.done.
cd "$(dirname "$0")"
for b in $(seq 2 209); do nice -n 19 ./rect $b 1 1; done
for b in $(seq 2 30); do nice -n 19 ./rect $b 2 1; done
for b in $(seq 2 12); do nice -n 19 ./rect $b 3 1; done
for b in 2 3 4 5 6; do nice -n 19 ./rect $b 4 1; done
for b in 2 3 4; do nice -n 19 ./rect $b 5 1; done
for b in 2 3; do nice -n 19 ./rect $b 6 1; done
for s in 7 8 9 10 11 12; do nice -n 19 ./rect 2 $s 1; done
nice -n 19 ./rect 3 7 1
date -u > sweep.done
