#!/bin/sh
# PR 164 referee B: one sequential run of loss at levels 1-4 (each step one process).
cd ~/claude/contrib-check-pr164-b
L1=$(seq 3 1500 | tr '\n' ' ')
L2=$(seq 3 250 | tr '\n' ' ')
L3=$(seq 3 70 | tr '\n' ' ')
L4=$(seq 3 30 | tr '\n' ' ')
nice -n 19 ./loss 1 $L1 2310 4620 9240 19683 27000 30011 30030 32768 > out1.txt 2>&1
nice -n 19 ./loss 2 $L2 256 343 360 401 420 422 512 > out2.txt 2>&1
nice -n 19 ./loss 3 $L3 81 90 96 101 120 > out3.txt 2>&1
nice -n 19 ./loss 4 $L4 32 36 42 > out4.txt 2>&1
date -u > DONE
