#!/bin/bash
# Referee A, PR 338 (h): sequential searches on the M4, one process at a time, nice 19. Writes out_h.txt, then DONE.
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for c in "20 1 2" "30 1 30" "60 4 5" "50 2 60" "60 3 60" "80 5 20" "90 5 30" "100 5 30" "40 1 60" "80 4 60"; do
  set -- $c
  nice -n 19 $PY -I search_h.py $1 $2 $3 0 1/2 1/3 >> out_h.txt 2>> err_h.txt
done
date -u > DONE
