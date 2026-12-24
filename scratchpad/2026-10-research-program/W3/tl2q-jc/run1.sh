#!/bin/sh
# run1 (tl2q-jc): one-step enumeration at q = 5, 7, 11 and the budget rates; marker run1.done.
python3 -I onestep.py 5 5 > onestep_out.txt 2>&1
python3 -I onestep.py 7 4 >> onestep_out.txt 2>&1
python3 -I onestep.py 11 3 >> onestep_out.txt 2>&1
python3 -I budget.py > budget_out.txt 2>&1
date -u > run1.done
