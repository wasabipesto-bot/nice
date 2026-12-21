#!/bin/bash
cd ~/claude/c6b-check-b
PY=~/claude/line-a/venv/bin/python
for args in "17 5 1 56 68" "17 5 -1 53 67" "19 6 1 56 68" "19 6 -1 53 67" "21 0 -1 53 67" "23 0 1 56 68" "23 0 -1 53 67" "25 0 1 56 68" "25 0 -1 53 67" "25 9 -1 53 67" "27 0 1 56 68" "27 0 -1 53 67"; do
  nice -n 19 $PY run.py $args >> out1.jsonl 2>> err1.txt
done
echo done >> out1.jsonl
