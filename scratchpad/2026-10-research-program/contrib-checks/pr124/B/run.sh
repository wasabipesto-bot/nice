#!/bin/sh
# one process at a time, niced; outputs in this directory
./tent 1 60 0 11 6 > out_r1-60_allA_T1-6r.txt
./tent 61 400 1 12 > out_r61-400_selA_selT.txt
echo done > DONE
