#!/bin/bash
# Referee A, PR 184. Runs sequentially (one process at a time).
cd ~/claude/contrib-check-pr184-a || exit 1
echo $$ > run.pid
/opt/homebrew/bin/python3 -I -B exps.py > exps.out 2>&1
/usr/bin/cc -O2 -o sums sums.c -lm > cc.out 2>&1
for N in 100000 1000000; do ./sums $N 1 > sums.$N.out 2>&1; done
./sums 10000000 0 > sums.10000000.out 2>&1
date -u > DONE
