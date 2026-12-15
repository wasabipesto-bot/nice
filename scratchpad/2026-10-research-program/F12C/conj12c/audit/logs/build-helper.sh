#!/bin/bash
# usage: build-helper.sh <target>   (one lake process, foreground)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj12c || exit 99
t=$1; log=logs/$t.log
s=$(date +%s)
nice -n 10 timeout 580 lake build "$t" > "$log" 2>&1
rc=$?
e=$(date +%s)
echo "$t exit=$rc secs=$((e-s)) end=$(date -u +%H:%M:%S)" | tee -a logs/summary.txt
tail -4 "$log"
