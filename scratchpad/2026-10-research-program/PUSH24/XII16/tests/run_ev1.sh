#!/bin/bash
# XII-16 driver on eventeo: ONE process at a time, sequential. nice -n 15, ulimit -v 2000000.
cd ~/research/xii16
ulimit -v 2000000
echo "start $(date -u)" > run1.log
python3 -I w4_ends.py w4_fam.out data/fam.jsonl >> run1.log 2>&1
python3 -I w4_ends.py w4_all.out data/all.jsonl.gz >> run1.log 2>&1
python3 -I w3_large.py 40 6 11 100000 100000000 > w3_large.out 2>> run1.log
python3 -I w3b_resonant.py 300 40 7 20000 4000000 > w3b_big.out 2>> run1.log
python3 -I w3b_resonant.py 150 400 9 300 3000 > w3b_small.out 2>> run1.log
python3 -I w4_ends.py w4_cls.out data/cls.jsonl.gz >> run1.log 2>&1
python3 -I w4_ends.py w4_five.out data/five.jsonl.gz >> run1.log 2>&1
python3 -I w4_ends.py w4_elines.out data/elines.jsonl.gz >> run1.log 2>&1
python3 -I w2_criterion.py list 3 2 720 840 1260 1001 1024 729 2187 1331 1028 1017 1036 1099 1183 > w2_list.out 2>> run1.log
echo "all done $(date -u)" >> run1.log
