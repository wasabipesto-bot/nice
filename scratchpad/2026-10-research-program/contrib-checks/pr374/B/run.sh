#!/bin/sh
# Referee B, PR 374: the two runs on the M4 (nice 19, at most two processes, each under 560 s).
cd "$(dirname "$0")"
( for s in "b10000 10000 1 1" "b10001 10001 1 1" "b10004 10004 1 1" "b10007 10007 1 1" "b10000.5 20001 2 0" "b31415.9 314159 10 0"; do
    set -- $s; nice -n 19 timeout 560 python3 -I pool.py "$1" "$2" "$3" "$4" 0; echo; done ) > runA.out 2>&1 &
( for s in "b100000 100000 1 1 0" "b100006 100006 1 0 0" "b108000 108000 1 0 0" "b9e6-window 9000000 1 0 1" "b27e9-window 27000000000 1 0 1"; do
    set -- $s; nice -n 19 timeout 560 python3 -I pool.py "$1" "$2" "$3" "$4" "$5"; echo; done ) > runB.out 2>&1 &
wait
