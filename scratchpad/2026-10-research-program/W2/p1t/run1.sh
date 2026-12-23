#!/bin/bash
# run1.sh (W2/P1T, on the M4 in ~/claude/w2-p1t): one process at a time, nice 19.
cd ~/claude/w2-p1t
cc -O2 -o tk tk.c && cc -O2 -o mtree mtree.c || exit 1
# b = 2q families, classes by v_2 (mtree), deepest first for small b
for q in 5 7 11 13; do timeout 1200 nice -n 19 ./mtree $((2*q)) 7 > m_$((2*q)).txt; done
for q in 17; do timeout 1200 nice -n 19 ./mtree $((2*q)) 6 > m_$((2*q)).txt; done
for q in 19 23 29 31; do timeout 1200 nice -n 19 ./mtree $((2*q)) 5 > m_$((2*q)).txt; done
for q in 37 41 43 47 53 59 61; do timeout 1200 nice -n 19 ./mtree $((2*q)) 4 > m_$((2*q)).txt; done
# Conjecture T at i = 1, 2, 3 for every b <= 200; at i = 1, 2 for 201 <= b <= 600
timeout 3000 nice -n 19 ./tk 3 200 4 > tk_3_200_K4.txt
timeout 3000 nice -n 19 ./tk 201 600 3 > tk_201_600_K3.txt
echo finished > run1.done
