#!/bin/bash
# Referee A driver: run.sh B SEED J TOP  (all words of words.py for base B), sequential.
b=$1; seed=$2; J=$3; TOP=$4; only=${5:-0}
[ -s w$b.txt ] || python3 -I words.py $b $seed > w$b.txt
i=0
while read bb a c u v tag; do
  i=$((i+1)); n=r${b}_$i
  if [ "$only" != 0 ] && [ "$only" != "$i" ]; then continue; fi
  echo "=== $tag"
  timeout 280 python3 -I fourier.py make $bb $a $c $u $v $n
  timeout 900 ./dft < $n.in > $n.dft
  timeout 900 python3 -I fourier.py analyze $n $J $TOP
done < w$b.txt
