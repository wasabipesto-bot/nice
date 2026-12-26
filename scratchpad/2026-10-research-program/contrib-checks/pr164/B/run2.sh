#!/bin/sh
# rerun with the fixed digit type (the first build stored digits in 8 bits: wrong for b >= 257)
cd ~/claude/contrib-check-pr164-b
/usr/bin/cc -O2 -o loss2 loss.c || exit 1
nice -n 19 ./loss2 1 $(seq 3 1500 | tr '\n' ' ') 2310 4620 9240 19683 27000 30011 30030 32768 > out1.txt 2>&1
nice -n 19 ./loss2 2 256 343 360 401 420 422 512 > out2b.txt 2>&1
date -u > DONE2
