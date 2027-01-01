#!/bin/sh
# S2L-A1: all test runs, sequential, one process at a time, nice 19.
cd "$(dirname "$0")"
( nice -n 19 ./t1_cubic 2 7; nice -n 19 ./t1_cubic 3 4; nice -n 19 ./t1_cubic 5 3; nice -n 19 ./t1_cubic 7 2; nice -n 19 ./t1_cubic 11 2 ) > t1.out 2> t1.err
( for b in 10 14 22 34 38; do nice -n 19 ./t2_cond $b 1 7; done; nice -n 19 ./t2_cond 10 2 7; nice -n 19 ./t2_cond 14 2 7 ) > t2.out 2> t2.err
( for b in 10 14 22 34 38; do nice -n 19 ./t3_toy $b 0 2 7 6 9 ABbCDPQR; done ) > t3w0.out 2> t3w0.err
( for b in 10 14 22; do nice -n 19 ./t3_toy $b 1 3 9 4 8 ABbCDPQ; done; for b in 34 38; do nice -n 19 ./t3_toy $b 1 3 8 4 8 ABbCDPQ; done ) > t3w1.out 2> t3w1.err
touch DONE
