#!/bin/bash
# runs inside the audit folder on the M4, one process at a time, nice 19
cd "$(dirname "$0")"
cc -O2 -o aud aud.c -lm || exit 1
for ps in "2 2 1" "2 3 1" "2 4 1" "2 5 1" "2 6 1" "3 2 1" "3 3 1" "3 4 1" "5 2 1" "5 3 1" "7 2 1" "11 2 1" \
          "2 7 0" "2 8 0" "2 9 0" "2 10 0" "3 5 0" "3 6 0" "5 4 0" "7 3 0" "13 2 0" "17 2 0" "19 2 0" "23 2 0"; do
  set -- $ps
  ./aud $1 $2 $3 > out_p$1_s$2.txt 2>&1
done
date -u > runA.done
