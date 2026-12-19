#!/bin/bash
# Referee A PR 92: sequential runs, one process at a time
cd ~/research/contrib-check-pr92-a
ulimit -v 3000000
LIMSCAN=1 nice -n 15 python3 -I ledger.py 16000000 5 6 > limscan.out 2>&1
for M in 15800000 15600000 15400000 15200000; do
  SWEEP=1 nice -n 15 python3 -I ledger.py $M 4 > s4_$M.out 2>&1
done
for M in 15000000 14000000 12000000; do
  SWEEP=1 nice -n 15 python3 -I ledger.py $M > sweep_$M.out 2>&1
done
echo done > sweep2.done
