#!/bin/bash
cd ~/claude/c6b-check-b
PY=~/claude/line-a/venv/bin/python
for args in "29 0 1 56 68" "29 0 -1 53 67"; do
  nice -n 19 $PY run.py $args >> out6.jsonl 2>> err6.txt
done
echo done >> out6.jsonl
