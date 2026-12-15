#!/bin/bash
# one Lean process at a time, in the foreground; usage: ./build.sh <logname> <module> [modules...]
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/scratch-12c
log=logs/$1.log; shift
: > $log
for m in "$@"; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  nice -n 10 timeout 540 lake build $m >> $log 2>&1
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
