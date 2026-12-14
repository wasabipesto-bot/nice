#!/bin/bash
cd ~/research/adv-c12sharp
until grep -q DONE lemma1.out; do sleep 10; done
{
for H in 0.085 0.3 0.5; do
  for M in 1000003 2000003 5000081; do
    a=$(python3 -c "print(int($H*$M/18))"); N=$(python3 -c "import math; print(math.ceil(0.195*$M))")
    nice -n 10 timeout 600 ./hexerr $M $a $N 200 7
  done
done
for M in 10000019; do
  a=$(python3 -c "print(int(0.085*$M/18))"); N=$(python3 -c "import math; print(math.ceil(0.195*$M))")
  nice -n 10 timeout 900 ./hexerr $M $a $N 60 7
done
echo DONE
} > hexerr.out 2>&1
