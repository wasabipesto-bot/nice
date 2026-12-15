#!/bin/bash
# one Lean process at a time, in the foreground; usage: ./build.sh <logname> [modules...]
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj12c
log=logs/$1.log; shift
mods="$@"
[ -z "$mods" ] && mods="F12C.Defs F12C.Scale F12C.Freq F12C.Binary F12C.Decomp F12C.Short F12C.Long F12C.Main F12C"
: > $log
for m in $mods; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  nice -n 10 timeout 900 lake build $m >> $log 2>&1
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
