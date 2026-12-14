#!/bin/sh
# XII-10, Computation X (part of Theorem B(b)), one command:  ./compX.sh      (about 10 s; no file above 5 MB is kept)
#   exc.in            the 192 lines "q0 tau r N_r" (16 classes, r = 1..12, the profile of Theorem B)
#   exc.out           the triples (q0, tau, r, nu) whose integer q0^2 nu^3 - r^3 tau^2 has a prime factor >= 1,777,778
#   exc_digits.in     the exceptional digits, one line "b n x1 ... xn" per prime
#   exc_probe.S.out   the prober's lines for them (U lines if any, one S line per base, PROBE-END)
#   exc_probe.verify  the check of every witness with big integers
cd "$(dirname "$0")" || exit 1
cc -O2 -o exc exc.c && cc -O2 -o probe probe.c || exit 1
python3 -I - > exc.in <<'PY' || exit 1
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.getcwd())
import lib10 as L
prof = L.profile_V()
for q, t in L.classes_V():
    for r in range(1, L.R0_V + 1):
        print(q, t, r, prof[r - 1])
PY
./exc 1777778 < exc.in > exc.out || exit 1
python3 -I exc_digits.py exc.out > exc_digits.in || exit 1
./probe run w < exc_digits.in > exc_probe.w.out || exit 1
grep -v '^W' exc_probe.w.out > exc_probe.S.out
python3 -I probe_check.py wit exc_probe.w.out > exc_probe.verify 2>&1
rm -f exc_probe.w.out
tail -1 exc.out; grep -c '^S' exc_probe.S.out; grep -c '^U' exc_probe.S.out; cat exc_probe.verify
