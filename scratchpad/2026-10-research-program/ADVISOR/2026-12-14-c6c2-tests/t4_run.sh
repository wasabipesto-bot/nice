#!/bin/bash
# sequential: export then evaluate, one process at a time
cd ~/research/adv-c6c2
for km in "$@"; do
  set -- $km
  k=${km%,*}; m=${km#*,}
  C6C2_MODE=$MODE C6C2_PARITY=$PAR C6C2_DA=$DA C6C2_DC=$DC nice -n 10 timeout 1200 python3 -I t4_export.py $k $m > exp_$k_$m.txt || { echo "export fail $k $m"; continue; }
  nice -n 10 timeout 1200 ./t4_eval < exp_$k_$m.txt
  rm -f exp_$k_$m.txt
done
