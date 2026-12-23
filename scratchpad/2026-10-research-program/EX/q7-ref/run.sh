#!/bin/sh
# run sequentially (one process at a time), nice 19
cd ~/claude/exq-q7ref
nice -n 19 ./stepsc sq > out_sq.txt 2>&1
nice -n 19 ./stepsc phi > out_phi.txt 2>&1
nice -n 19 ./stepsc weyl > out_weyl.txt 2>&1
nice -n 19 ./stepsc diag 3 1 2 1 2 243 400 1 > out_diag.txt 2>&1
nice -n 19 ./stepsc diag 3 1 1 1 2 162 400 2 >> out_diag.txt 2>&1
nice -n 19 ./stepsc diag 5 1 1 1 1 625 60 3 >> out_diag.txt 2>&1
nice -n 19 python3 -I steps.py > out_steps.txt 2>&1
echo ALLDONE >> out_steps.txt
