#!/bin/sh
# Referee A, PR 356: sequential runs of units.py (one process at a time), nice 19.
# Run as: nohup sh runall.sh > runall.out 2>&1 &   (runall.out is units.out in this folder)
P=/opt/homebrew/bin/python3
for args in "490000 3/2 96791 217777" "490000 2/3 145186 490000" \
            "490000 3/2 150000 170000 2 7" "490000 2/3 200000 220000 1 3" \
            "1000000 3/2 197531 444444" "1000000 2/3 296297 400000"; do
  nice -n 19 $P -I units.py $args
done
echo DONE
