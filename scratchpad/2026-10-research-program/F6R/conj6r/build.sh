#!/bin/bash
# one Lean process at a time, in the foreground; usage: ./build.sh <logname> [modules...]
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj6r
log=logs/$1.log; shift
mods="$@"
[ -z "$mods" ] && mods="F6R.Machine F6R.Prog F6R.Width F6R.Spec F6R.Arith F6R.Blocks F6R.Run F6R.Main F6R"
: > $log
for m in $mods; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  nice -n 10 timeout 900 lake build $m >> $log 2>&1
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
