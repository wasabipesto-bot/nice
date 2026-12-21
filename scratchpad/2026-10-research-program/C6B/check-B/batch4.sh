#!/bin/bash
cd ~/claude/c6b-check-b
PY=~/claude/line-a/venv/bin/python
for args in "27 0 1 56 68" "27 0 -1 53 67" "29 0 1 56 68" "29 0 -1 53 67"; do
  nice -n 19 $PY run.py $args >> out5.jsonl 2>> err5.txt
done
echo done >> out5.jsonl
