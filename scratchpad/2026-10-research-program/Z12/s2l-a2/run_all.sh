#!/bin/sh
# S2L-A2 tests: compile and run sequentially at nice 19 (one process at a time); marker file DONE at the end.
cd "$(dirname "$0")" || exit 1
cc -O2 -o t1 t1_partition.c -lm 2> cc.err && cc -O2 -o t2 t2_mass.c -lm 2>> cc.err && cc -O2 -o t3 t3_weyl.c -lm 2>> cc.err || { echo fail > DONE; exit 1; }
nice -n 19 ./t1 10 3 4 1 1 4 1 1000 450 1 > t1_b10_H1.out 2> t1.err
nice -n 19 ./t1 10 3 4 1 1 4 4 1000 450 1 > t1_b10_H4.out 2>> t1.err
nice -n 19 ./t1 14 3 3 1 1 4 1 2000 450 2 > t1_b14_H1.out 2>> t1.err
nice -n 19 ./t1 14 3 3 1 1 4 3 2000 450 2 > t1_b14_H3.out 2>> t1.err
nice -n 19 ./t2 10 6 1 7 3 > t2.out 2> t2.err
nice -n 19 ./t2 10 6 2 9 4 >> t2.out 2>> t2.err
nice -n 19 ./t2 14 5 1 5 5 >> t2.out 2>> t2.err
nice -n 19 ./t2 22 4 1 5 6 >> t2.out 2>> t2.err
nice -n 19 ./t3 24 0 1 3 > t3.out 2> t3.err
nice -n 19 ./t3 32 0 1 3 >> t3.out 2>> t3.err
nice -n 19 ./t3 48 0 1 3 >> t3.out 2>> t3.err
nice -n 19 ./t3 48 1 7 3 >> t3.out 2>> t3.err
nice -n 19 ./t3 64 0 1 3 >> t3.out 2>> t3.err
date -u > DONE
