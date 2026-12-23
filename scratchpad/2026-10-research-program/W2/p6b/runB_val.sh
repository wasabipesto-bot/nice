#!/bin/bash
cd ~/claude/w2-p6b
date -u > runB_val.started
nice -n 19 python3 -I partb.py 12 100 partb_val_12_100.txt
for b in 150 200 300 400; do nice -n 19 python3 -I partb.py $b $b partb_val_$b.txt; done
date -u > runB_val.finished
