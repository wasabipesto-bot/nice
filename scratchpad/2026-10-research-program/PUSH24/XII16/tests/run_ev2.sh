#!/bin/bash
# XII-16 driver 2 on eventeo: sequential, one process.
cd ~/research/xii16
ulimit -v 2000000
echo "start $(date -u)" > run2.log
python3 -I t6_table.py 2 5 > t6_2e17.out 2>> run2.log
python3 -I t6_table.py 2 6 10200000000 > t6_1e10.out 2>> run2.log
python3 -I w2_criterion.py range 150 330 3 1 > w2_range_150_330.out 2>> run2.log
python3 -I w1_identities.py 200000 2 > w1_big.out 2>> run2.log
echo "all done $(date -u)" >> run2.log
