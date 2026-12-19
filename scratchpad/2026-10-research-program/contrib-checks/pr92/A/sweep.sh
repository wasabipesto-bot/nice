#!/bin/bash
# Referee A PR 92: sequential runs, one process at a time
cd ~/research/contrib-check-pr92-a
ulimit -v 3000000
LIMS=1,1 nice -n 15 python3 -I ledger.py 16000000 5 6 > lims11.out 2>&1
for M in 15000000 14000000; do
  nice -n 15 python3 -I ledger.py $M > run$M.out 2>&1
done
echo done > sweep.done
