#!/bin/bash
# P4T process 2: run A at b=17..29 (b mod 5 != 1), run B at b=128, 102, model controls.  End marker: DONE2.
cd ~/claude/w2-p4t
for b in 17 18 19 20 22 23 24 25 27 28 29; do cc -O2 -DBB=$b -o tba_$b tba_exh.c -lm && ./tba_$b > out_A_$b.txt; done
for b in 128 102; do ./tba_samp $b 300000000 1 bounds_$b.txt > out_B_$b.txt; done
for b in 102 128 199 200; do ./tba_samp $b 100000000 2 bounds_$b.txt model > out_M_$b.txt; done
date -u > DONE2
