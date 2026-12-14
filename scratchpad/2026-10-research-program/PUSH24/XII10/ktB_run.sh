#!/bin/sh
# XII-10 KT-B: Hann sums for every digit of the even classes of 3 !| x on the 220 primes of SKETCH (ktB_nomed.out),
# and in addition the median split on every fifth prime (ktB_med.out).  One process.
cd "$(dirname "$0")" || exit 1
cc -O2 -o ktB ktB.c -lm || exit 1
python3 -I ktB_gen.py std > ktB_all.in 2> ktB.classes || exit 1
python3 -I - <<'PY'
Ms = sorted({int(l.split()[0]) for l in open('ktB_all.in')})
med = set(Ms[::5])
with open('ktB_med.in', 'w') as f, open('ktB_nomed.in', 'w') as g:
    for l in open('ktB_all.in'):
        (f if int(l.split()[0]) in med else g).write(l)
PY
./ktB 0 < ktB_nomed.in > ktB_nomed.out
./ktB 1 < ktB_med.in > ktB_med.out
date -u > ktB.done
