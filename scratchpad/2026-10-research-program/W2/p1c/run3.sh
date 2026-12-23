#!/bin/bash
# run3.sh (M4): one process at a time, nice -n 19.
cd ~/claude/w2-p1c
cc -O2 -o t23 t23.c
timeout 3000 nice -n 19 ./t23 3 600 2 > out_t2.txt 2>&1; echo "rc=$?" >> out_t2.txt
timeout 3000 nice -n 19 ./t23 3 150 3 > out_t3.txt 2>&1; echo "rc=$?" >> out_t3.txt
timeout 3000 nice -n 19 python3 -I ubound.py check < counts2.txt > check2.txt 2>&1; echo "rc=$?" >> check2.txt
timeout 6000 nice -n 19 python3 -I ubound.py scan 400 > scan400.txt 2>&1; echo "rc=$?" >> scan400.txt
echo ALLDONE > run3.done
