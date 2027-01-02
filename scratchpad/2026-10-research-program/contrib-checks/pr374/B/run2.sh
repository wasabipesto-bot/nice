#!/bin/sh
# Referee B, PR 374: second run on the M4 (one process, about two minutes).
cd "$(dirname "$0")"
for s in "b10000 10000 1 1 0" "b108000 108000 1 0 0" "b9e6-window 9000000 1 0 1" "b27e9-window 27000000000 1 0 1"; do
  set -- $s; nice -n 19 timeout 300 python3 -I pool.py "$1" "$2" "$3" "$4" "$5"; echo; done > run2.out 2>&1
