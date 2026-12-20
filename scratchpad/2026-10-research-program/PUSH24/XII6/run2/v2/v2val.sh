#!/bin/sh
# run2 v2 validation (a): $1 = tag, then the c12x_v2 arguments.  Output: v2val_TAG.out (lines WTS/WT/WR + summary), v2val_TAG.log
cd ~/claude/c12-run2
T=$1; shift
date -u > v2val_$T.log
./c12x_v2 "$@" > v2val_$T.out 2>> v2val_$T.log; echo "exit $?" >> v2val_$T.log
tail -1 v2val_$T.out >> v2val_$T.log
date -u >> v2val_$T.log; echo "all done" >> v2val_$T.log
