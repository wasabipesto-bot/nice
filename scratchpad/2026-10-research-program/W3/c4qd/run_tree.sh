#!/bin/sh
# C4QD tree counts (the M4, nice 19, one process at a time)
cd "$(dirname "$0")"
for b in 57 60 69 93 105 120 129; do timeout 900 nice -n 19 python3 -I -B qd.py tree $b 3; done > tree3.out 2>&1
for b in 60 90 110; do timeout 900 nice -n 19 python3 -I -B qd.py tree $b 5 9; done > tree5.out 2>&1
timeout 1500 nice -n 19 python3 -I -B qd.py tree 150 3 > tree150.out 2>&1
touch tree.done
