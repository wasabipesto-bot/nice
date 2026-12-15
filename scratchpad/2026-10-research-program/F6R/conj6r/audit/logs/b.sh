#!/bin/bash
# usage: b.sh <target>   (one lake build, foreground, logged)
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj6r
t=$1; log=audit-logs/build-$t.log
s=$(date +%s)
nice -n 10 timeout 580 lake build "$t" > "$log" 2>&1
ec=$?
e=$(date +%s)
echo "$t exit=$ec wall=$((e-s))s" | tee -a audit-logs/summary.txt
grep -E "Built|✖|error" "$log" | grep -v "^warning" | tail -8
grep -ic sorry "$log" | sed "s/^/sorry-mentions=/"
