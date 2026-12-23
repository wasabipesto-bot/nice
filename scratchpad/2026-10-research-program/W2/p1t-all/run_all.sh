#!/bin/bash
# run_all.sh (P1T-ALL-LEVELS): tests of the closed forms and the computed certificates at i = 10, 12. One process at a time.
cd ~/claude/w2-p1t-all/p1t-all
nice -n 19 python3 -I closedtest.py zeros 60 > out_zeros.txt 2>&1
nice -n 19 python3 -I closedtest.py fam 3 4 5 6 7 8 9 10 11 12 > out_fam.txt 2>&1
nice -n 19 python3 -I closedtest.py grand 6 8 10 > out_grand.txt 2>&1
cd ../p1t-even
nice -n 19 python3 -I evenlp.py 10 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 plain > out_i10.txt 2>&1
nice -n 19 python3 -I pay.py 10 out_i10.txt > pay_10.txt 2>&1
nice -n 19 python3 -I evenlp.py 12 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 plain > out_i12.txt 2>&1
nice -n 19 python3 -I pay.py 12 out_i12.txt > pay_12.txt 2>&1
date -u > ../p1t-all/run_all.done
