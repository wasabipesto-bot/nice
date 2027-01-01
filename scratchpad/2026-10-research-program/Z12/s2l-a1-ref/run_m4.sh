#!/bin/sh
# Sequential referee run on the compute machine, at nice 19; writes DONE at the end.
cd "$(dirname "$0")"
cc -O2 -o r1_cubic r1_cubic.c -lm
( ./r1_cubic 2 10; ./r1_cubic 3 5; ./r1_cubic 5 3; ./r1_cubic 7 2; ./r1_cubic 11 2 ) > r1_cubic.out 2> r1_cubic.err
python3 -I r2_checks.py > r2_checks.out 2> r2_checks.err
date -u > DONE
