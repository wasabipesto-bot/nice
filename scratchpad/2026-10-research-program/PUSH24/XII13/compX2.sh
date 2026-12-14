#!/bin/sh
# XII-13: the exceptional digits of the finite range (Theorem R(b)); NOT part of Theorem C.   ./compX2.sh
# Same pipeline as compX.sh with the 49 classes of 3 !| x listed at 7,875,024 and the threshold 10,819,336: every
# digit of these classes violating P* at a prime M >= 10,819,336 (in particular for 10,819,336 <= M < M3).
#   exc2.summary, exc2_probe.summary     (only summaries are kept)
cd "$(dirname "$0")" || exit 1
cc -O2 -o exc3 exc3.c && cc -O2 -o probe3 probe3.c || exit 1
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
MLOW=10819336
echo "MLOW = $MLOW; classes listed at 7875024; lines of exc2.in: $(wc -l < exc2.in)" > exc2.summary
./exc3 "$MLOW" < exc2.in 2>> exc2.summary | python3 -I exc_digits3.py 2>> exc2.summary | ./probe3 run 7 100 w | python3 -I probe_check3.py wit - 7 100 > exc2_probe.summary 2>&1
echo "exit status of the witness check: $?" >> exc2_probe.summary
rm -f exc2.in
cat exc2.summary exc2_probe.summary
