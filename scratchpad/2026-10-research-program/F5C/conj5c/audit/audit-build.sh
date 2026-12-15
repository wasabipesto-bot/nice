#!/bin/bash
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj5c
for m in Interior Design Macro Strings HighPart Expansion SwitchAux Switch Compare Lifts Solve Main IC20 Classes20 Final; do
  s=$(date -u +%H:%M:%S)
  nice -n 19 lake build F5C.$m > build-$m.log 2>&1; e=$?
  echo "F5C.$m exit=$e $s-$(date -u +%H:%M:%S)" >> build-status.txt
  [ $e -ne 0 ] && exit $e
done
s=$(date -u +%H:%M:%S); nice -n 19 lake build > build-full.log 2>&1; e=$?
echo "full exit=$e $s-$(date -u +%H:%M:%S)" >> build-status.txt
echo DONE >> build-status.txt
