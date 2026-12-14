#!/bin/bash
# sequential build, one Lean process at a time; usage: ./build.sh <logname> <file.lean or module>...
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/scratch-6a
log=logs/$1.log; shift
: > $log
for m in "$@"; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  case "$m" in
    *.lean) nice -n 10 timeout 1500 lake env lean "$m" >> $log 2>&1 ;;
    *) nice -n 10 timeout 1500 lake build "$m" >> $log 2>&1 ;;
  esac
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
