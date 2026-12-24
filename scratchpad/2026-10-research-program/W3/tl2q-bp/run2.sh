#!/bin/sh
# run2 (tl2q-bp, leg 3): exact enumeration test of Lemma P1 at b = 10, 14, 22, 26; marker run2.done.
for a in "5 6" "7 5" "11 4" "13 4"; do python3 -I p1.py $a; done > p1_out.txt 2>&1
date -u > run2.done
