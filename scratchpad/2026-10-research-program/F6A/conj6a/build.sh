#!/bin/bash
# sequential build, one Lean process at a time; usage: ./build.sh <logname> <file.lean or module>...
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj6a
log=logs/$1.log; shift
[ $# -eq 0 ] && set -- F6A.Defs F6A.Arith F6A.Prefix F6A.Params F6A.Inj F6A.Expand F6A.Length F6A.Count F6A.Main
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
