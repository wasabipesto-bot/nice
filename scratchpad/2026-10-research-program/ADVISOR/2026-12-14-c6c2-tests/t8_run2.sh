#!/bin/bash
# sequential: reset2 export then C evaluator; args k[,j]
cd ~/research/adv-c6c2
for kj in "$@"; do
  k=${kj%,*}; j=${kj#*,}; [ "$j" = "$kj" ] && j=auto
  nice -n 10 timeout 1500 python3 -I reset2.py $k $j test
  nice -n 10 timeout 1500 python3 -I reset2.py $k $j export > exp2.txt || { echo "export fail $k $j"; continue; }
  nice -n 10 timeout 1500 ./t4_eval < exp2.txt
  rm -f exp2.txt
done
