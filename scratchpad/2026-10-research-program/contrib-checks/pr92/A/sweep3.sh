#!/bin/bash
cd ~/research/contrib-check-pr92-a
ulimit -v 3000000
for M in 15000000 14000000 12000000; do
  SWEEP=1 nice -n 15 python3 -I ledger.py $M 5 6 > sweep_$M.out 2>&1
done
echo done > sweep3.done
