#!/bin/bash
# Usage: timing.sh OUTFILE [C1num C1den] -- six bases per size, single thread, nice 19; user time from /usr/bin/time.
out=$1; shift
cd "$(dirname "$0")"
for B0 in 100000 200000 500000 1000000 2000000 4000000 8000000; do
  for off in 3 1234 5678 23456 45679 77777; do
    b=$((B0 + off)); [ $((b % 5)) -eq 1 ] && b=$((b + 1))
    nice -n 19 ./bridge time $b 2>&1 >/dev/null "$@" | tr '\n' ' '
    echo
  done
done > "$out"
