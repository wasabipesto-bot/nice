#!/bin/bash
# Referee B, PR 216: detached batch 2. Started with: nohup bash run2.sh
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
nice -n 19 timeout 600 $PY -I t9.py 20 > t9_b20.out 2>&1
nice -n 19 timeout 1200 $PY -I t3.py 80 prog 5 16 2 0,10,20,30,40,50,60,70 > t3_b80prog.out 2>&1
nice -n 19 timeout 900 $PY -I t3.py 60 prog 3 20 40 > t3_b60prog40.out 2>&1
date -u > run2.done
