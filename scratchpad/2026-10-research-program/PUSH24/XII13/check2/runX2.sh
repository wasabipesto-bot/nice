#!/bin/sh
cd ~/research/xii13check || exit 1
python3 -I - > exc2.in <<'PY' || exit 1
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.getcwd())
import lib13 as L
pall = L.profile_all()
thr, t1 = L.table1(L.M_T3, L.ALPHA)
for q, t, s in t1:
    for r in range(1, L.R_A1 + 1):
        print(q, t, r, pall[r - 1])
PY
./exc3 10819336 < exc2.in 2> X2.err | python3 -I exc_digits3.py > X2.dig 2>> X2.err
./probe3 run 7 100 w < X2.dig > X2.wit
