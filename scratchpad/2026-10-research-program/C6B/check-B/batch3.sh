#!/bin/bash
cd ~/claude/c6b-check-b
PY=~/claude/line-a/venv/bin/python
for args in "21 0 1 56 68" "21 0 -1 53 67" "23 0 1 56 68" "23 0 -1 53 67" "25 0 1 56 68" "25 0 -1 53 67" "27 0 1 56 68" "27 0 -1 53 67" "25 9 -1 53 67" "19 6 1 56 68"; do
  nice -n 19 $PY lemma5.py $args >> l5.jsonl 2>> l5.err
done
nice -n 19 $PY run.py 29 0 -1 53 67 >> out4.jsonl 2>> err4.txt
echo done >> out4.jsonl
