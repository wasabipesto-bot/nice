#!/bin/bash
# sensitivity: the same 2,666 triples with 16,000,000 replaced by M; one process at a time
cd ~/research/recomp-pr98
for M in "$@"; do
  export RECOMP_M=$M
  nice -n 15 python3 -I rows.py > rows_M$M.log 2>&1
  nice -n 15 python3 -I ledger.py prep >> rows_M$M.log 2>&1
  for r in 3-3 4-4 4-8 7-7 8-8 9-9 9-27; do nice -n 15 ./off < off_in_${r}_M$M.txt > off_out_${r}_M$M.txt; done
  nice -n 15 python3 -I ledger.py final > ledger_M$M.log 2>&1
done
echo all done > run_M.done
