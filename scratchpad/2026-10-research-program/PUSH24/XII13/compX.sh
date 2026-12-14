#!/bin/sh
# XII-13, Computation X (part of Theorem C), one command:  ./compX.sh      (about 2 minutes; only summaries are kept)
#   exc.in             the lines "q0 tau r P*_r" (the classes of 3 !| x listed at M3, r = 1..60, the profile P*)
#   exc.summary        counts of exc3 (integers examined, zeros, exceptional triples) and of the digit list
#   exc_probe.summary  the prober's aggregate over the exceptional digits (cut 7/100) and the check of every witness
# Nothing else is written: the X lines, the digit list and the witnesses are piped.
cd "$(dirname "$0")" || exit 1
cc -O2 -o exc3 exc3.c && cc -O2 -o probe3 probe3.c || exit 1
python3 -I - > exc.in <<'PY' || exit 1
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.getcwd())
import lib13 as L
pall = L.profile_all()
thr, t1 = L.table1(L.M3, L.ALPHA)
for q, t, s in t1:
    for r in range(1, L.R_A1 + 1):
        print(q, t, r, pall[r - 1])
PY
MLOW=$(python3 -I -c "import sys,os; sys.dont_write_bytecode=True; sys.path.insert(0, os.getcwd()); import lib13; print(lib13.M3)")
echo "MLOW = $MLOW; lines of exc.in: $(wc -l < exc.in)" > exc.summary
./exc3 "$MLOW" < exc.in 2>> exc.summary | python3 -I exc_digits3.py 2>> exc.summary | ./probe3 run 7 100 w | python3 -I probe_check3.py wit - 7 100 > exc_probe.summary 2>&1
echo "exit status of the witness check: $?" >> exc_probe.summary
cat exc.summary exc_probe.summary
