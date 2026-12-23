#!/bin/bash
# Sequential referee jobs on the M4 (one python process at a time). Run from ~/claude/w2-p6ref.
cd "$(dirname "$0")"
date -u > run.log
python3 -I ref.py roots 12 100 11 > roots_12_100.txt 2>&1
python3 -I ref.py stored cert2_J0_33_100.txt 1 > stored_33_100.txt 2>&1
python3 -I ref.py fine 20 1 5 > fine_20_1.txt 2>&1
python3 -I ref.py fine 28 1 5 > fine_28_1.txt 2>&1
python3 -I ref.py fine 24 2 5 > fine_24_2.txt 2>&1
python3 -I ref.py fine 29 2 5 > fine_29_2.txt 2>&1
python3 -I ref.py split 20 5 > split.txt 2>&1
python3 -I ref.py split 28 5 >> split.txt 2>&1
python3 -I ref.py split 13 5 >> split.txt 2>&1
python3 -I ref.py thmd 2082 2083 2084 2085 2088 2089 2090 2092 2094 2097 2100 2500 3002 > thmd.txt 2>&1
python3 -I ref.py dsample 12 2200 70 7 12 13 14 17 2197 2198 2200 > dsample.txt 2>&1
date -u >> run.log
echo ALLDONE >> run.log
