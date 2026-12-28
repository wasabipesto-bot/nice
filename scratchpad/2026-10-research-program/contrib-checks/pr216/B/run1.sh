#!/bin/bash
# Referee B, PR 216: detached batch (one process at a time, sequential). Started with: nohup bash run1.sh
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
nice -n 19 timeout 600 $PY -I t4.py > t4.out 2>&1
nice -n 19 timeout 600 $PY -I t5.py > t5.out 2>&1
nice -n 19 timeout 900 $PY -I t6.py > t6.out 2>&1
nice -n 19 timeout 1500 $PY -I t3.py 40 prog 5 8 625 > t3_b40prog.out 2>&1
nice -n 19 timeout 1500 $PY -I t3.py 60 prog 3 20 6 > t3_b60prog.out 2>&1
nice -n 19 timeout 2400 $PY -I t3.py 30 res 0,1,2,3,4,5,6,7 > t3_b30res.out 2>&1
date -u > run1.done
