#!/bin/bash
# runver.sh W -- check2: my verifier over every author block file (worker W of 2), modpow on every end.
cd ~/research/xii12check || exit 1
W=$1; i=0
for f in $(ls ~/research/xii12/out/w_*.bin | sort -V); do
  if [ $((i % 2)) -eq "$W" ]; then
    lo=$(basename $f .bin | sed 's/w_//')
    nice -n 10 timeout 900 ./myver $f out/s_$lo.txt 1 > out/v_$lo.txt 2>&1
    echo "rc $? $lo" >> out/v_$lo.txt
  fi
  i=$((i+1))
done
echo "worker $W done $(date -u)" >> out/finished
