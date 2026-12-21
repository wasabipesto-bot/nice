#!/bin/bash
PY=~/claude/line-a/venv/bin/python
run(){ nice -n 19 $PY fam.py "$@" > log_$1.txt 2>&1; echo "$1 done $(date -u)" >> batch.log; }
run S29j5 29 5 1 224 720 272 720
run E29j5 29 5 -1 212 720 268 720
run S31j6 31 6 1 224 720 272 720
run E31j6 31 6 -1 212 720 268 720
echo ALL2 DONE >> batch.log
