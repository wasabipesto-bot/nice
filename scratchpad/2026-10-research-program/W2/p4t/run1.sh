#!/bin/bash
# P4T process 1: run A at b=30, run B at b=200, 199.  End marker: DONE1.
cd ~/claude/w2-p4t
cc -O2 -DBB=30 -o tba_30 tba_exh.c -lm && ./tba_30 > out_A_30.txt
for b in 200 199; do ./tba_samp $b 300000000 1 bounds_$b.txt > out_B_$b.txt; done
date -u > DONE1
