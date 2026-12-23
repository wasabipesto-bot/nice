#!/bin/bash
# Q11 batch on the M4: one process at a time, nice 19, each run under timeout.
cd ~/claude/ex-q11 || exit 1
date -u > run.start
cc -O2 -o dext dext.c -lm || exit 1
./dext 3 4 1 1 1 1 check > check.out
for bl in "3 6" "3 7" "5 4" "5 5" "7 4" "7 5"; do
  for h in 1 2; do
    for fam in 0 1 2; do
      set -- $bl
      timeout 400 ./dext $1 $2 1 $h $fam 1 > d_b$1L$2h${h}f$fam.out
    done
  done
done
date -u > run.done
