#!/bin/bash
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj12b
m=$1; s=$(date +%s)
nice -n 10 timeout 580 lake build $m > logs/$m.log 2>&1; e=$?
echo "$m exit=$e secs=$(( $(date +%s)-s ))" | tee -a logs/summary.txt
grep -ci sorry logs/$m.log | sed "s/^/sorry-mentions=/"
tail -3 logs/$m.log
