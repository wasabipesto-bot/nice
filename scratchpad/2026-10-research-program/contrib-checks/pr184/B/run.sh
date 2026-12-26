#!/bin/bash
# Referee B, PR 184: one sequential run (started detached with nohup nice -n 19 bash run.sh)
cd "$(dirname "$0")"
echo $$ > run.pid
/usr/bin/cc -O2 -o sums sums.c -lm || { echo COMPILE-FAILED > DONE; exit 1; }
rm -f out_*.csv
seed=100
for b in 10 30; do
  for N in 100000:3000 300000:1500 1000000:800 3000000:300 10000000:120; do
    n=${N%%:*}; c=${N##*:}
    for m in 4 5 2 3; do
      cc=$c; [ $m -ne 4 ] && cc=$((c/3))
      seed=$((seed+1))
      ./sums $m $n $b $cc $seed >> out_m${m}_b${b}.csv
    done
  done
done
# prime-power N (EX.11 resonance), v = p^s
for pk in 7:5764801 2:8388608 3:4782969 5:9765625 11:19487171; do
  p=${pk%%:*}; n=${pk##*:}; seed=$((seed+1))
  ./sums 6 $n $p 40 $seed >> out_m6.csv
done
/opt/homebrew/bin/python3 -I analyse.py > summary.txt 2>&1
date -u > DONE
