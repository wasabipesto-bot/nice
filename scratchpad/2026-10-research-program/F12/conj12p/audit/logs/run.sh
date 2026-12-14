#!/bin/bash
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/audit-conj12p
for m in Defs Digits Forms Bridge Trig Split Expsum Cert Endgame Main; do
  s=$(date -u +%s)
  nice -n 10 timeout 1500 lake build F12.$m > logs/build-$m.log 2>&1
  echo "F12.$m exit=$? secs=$(( $(date -u +%s) - s ))" >> logs/status.txt
done
nice -n 10 timeout 1500 lake build F12 > logs/build-F12.log 2>&1; echo "F12 exit=$?" >> logs/status.txt
nice -n 10 timeout 1500 lake env lean Check.lean > logs/check.log 2>&1; echo "Check exit=$?" >> logs/status.txt
echo DONE >> logs/status.txt
