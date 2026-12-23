#!/bin/sh
# usage: run.sh b L data restarts   -- all (|S|, mode) configurations for one base, sequentially (one process)
b=$1; L=$2; data=$3; R=$4
c=$((L + L/2))
for mode in 1 2 3; do
  ./sq_adv $b $L $data $mode $R 7 $c
  ./sq_adv $b $L $data $mode $R 7 $((c-1)) $c
  ./sq_adv $b $L $data $mode $R 7 $((c-1)) $c $((c+1))
done
