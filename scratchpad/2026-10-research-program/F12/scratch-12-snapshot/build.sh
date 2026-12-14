#!/bin/bash
# sequential build, one Lean process at a time; usage: ./build.sh <logname> [modules...]
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/scratch-12
log=logs/$1.log; shift
mods="$@"
[ -z "$mods" ] && mods="F12.Defs F12.Digits F12.Trig F12.Split F12.Forms F12.Bridge F12.Expsum F12.Cert F12.Endgame F12.Main"
: > $log
for m in $mods; do
  echo "=== $m $(date -u +%H:%M:%S)" >> $log
  nice -n 10 timeout 1500 lake build $m >> $log 2>&1
  echo "=== exit $? $(date -u +%H:%M:%S)" >> $log
done
echo "ALL DONE" >> $log
