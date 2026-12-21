#!/bin/bash
PY=~/claude/line-a/venv/bin/python
run(){ nice -n 19 $PY fam.py "$@" > log_$1.txt 2>&1; echo "$1 done $(date -u)" >> batch.log; }
run S25j5 25 5 1 224 720 272 720
run S25j9 25 9 1 224 720 272 720
run S27 27 6 1 224 720 272 720
run E25j5 25 5 -1 212 720 268 720
run E27 27 6 -1 212 720 268 720
run S29g 29 9 1 215 720 271 720
run S29x 29 9 1 211 720 268 720
run S29c 29 9 1 224 720 272 720
run E29a 29 9 -1 212 720 268 720
run E29x 29 9 -1 211 720 268 720
echo ALL DONE >> batch.log
