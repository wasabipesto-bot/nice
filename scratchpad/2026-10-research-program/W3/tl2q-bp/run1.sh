#!/bin/sh
# run1 (tl2q-bp): b = 22 full depth 11, b = 26 depth 7, b = 34 depth 5; marker run1.done at the end.
cc -O2 -o bal bal.c || exit 1
./bal 22 11 4 200000 1 > bal_22_11.txt
./bal 26 7 4 200000 2 > bal_26_7.txt
./bal 34 5 3 200000 3 > bal_34_5.txt
date -u > run1.done
