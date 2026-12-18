#!/bin/bash
# one process at a time, nice 19
cd ~/claude/contrib-check-pr80-b
for c in small mid large; do
  nice -n 19 /opt/homebrew/bin/python3 -I run.py cases_$c.txt > jobs_$c 2> digits_$c.log
  nice -n 19 ./scan < jobs_$c > out_$c
done
echo ALLDONE > done.flag
