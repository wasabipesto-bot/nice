#!/bin/bash
cd ~/claude/c6b-check-b
PY=~/claude/line-a/venv/bin/python
for args in "21 0 1 56 68" "27 0 1 56 68" "19 6 1 56 68" "19 6 -1 53 67" "17 5 1 56 68" "29 0 1 56 68" "29 0 -1 53 67"; do
  nice -n 19 $PY run.py $args >> out2.jsonl 2>> err2.txt
done
echo done >> out2.jsonl
