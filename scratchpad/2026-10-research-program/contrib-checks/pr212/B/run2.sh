#!/bin/bash
# batch 2: (d) forced patterns in short intervals, single-mode Fourier under L; one process at a time
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for pq in "7 10" "5 16" "3 40"; do nice -n 19 $PY -I -B b212.py forced $pq 1/25; done
for pq in "5 14" "7 10" "5 16" "3 40"; do nice -n 19 $PY -I -B b212.py fourier $pq 1/25; done
nice -n 19 $PY -I -B b212.py fourier 7 10 1/5
echo MARK-RUN2-END
