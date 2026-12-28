#!/bin/bash
# batch 3: larger s at p = 2 (degenerate prime, formulas and independence only), one process at a time
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for pq in "2 85" "2 95"; do nice -n 19 $PY -I -B b212.py counts $pq 1/25,1/5,1/3; done
nice -n 19 $PY -I -B b212.py fourier 2 95 1/25
echo MARK-RUN3-END
