#!/bin/bash
cd ~/research/xii16
ulimit -v 2000000
echo "start $(date -u)" > run3.log
python3 -I t6_table.py 2 6 10200000000 > t6_1e10.out 2>> run3.log
python3 -I t6_table.py 1 8 > t6_2e17_b.out 2>> run3.log
echo "all done $(date -u)" >> run3.log
