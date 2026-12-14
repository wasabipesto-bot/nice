#!/bin/bash
# sequential build, one Lean process at a time; usage: ./build.sh <logname> [modules...]
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/scratch-12b
log=logs/$1.log; shift
mods="$@"
[ -z "$mods" ] && mods="F12B.Defs F12B.LumenChain F12B.LumenLift F12B.Scale F12B.Fourier F12B.Bins F12B.Linear F12B.Shift F12B.Tail F12B.Drift F12B.Freq F12B.Binary F12B.Junctions F12B.TwoRun F12B.Blocks F12B.Decomp F12B.Short F12B.Long F12B.Main"
: > $log
for m in $mods; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  nice -n 10 timeout 1500 lake build $m >> $log 2>&1
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
