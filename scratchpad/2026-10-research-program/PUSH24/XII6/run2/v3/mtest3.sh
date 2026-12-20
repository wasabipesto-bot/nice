#!/bin/bash
# v3 mutants of the word check.  Detectors: (1) production path at large L, where the schoolbook cross-check is off:
# run 1006425 and run 8000265 (exit code, output vs v2/v3 reference), word 15982665 15982662 7783194 1766829 (exit);
# (2) selftest (exit).  One line per mutant into mtest3_TAG.out.
cd ~/claude/c12-run2/mut3v3
T() { perl -e 'alarm shift; exec @ARGV' "$@"; }
TAG=$1; shift
for t in "$@"; do
  cc -O2 -w -o $t $t.c 2>$t.build || { echo "$t BUILD-FAIL" >> mtest3_$TAG.out; continue; }
  : > $t.sel; pe=0; for b in 1006425 8000265; do T 300 ./$t run $b $b >> $t.sel 2>> $t.err; r=$?; [ $r != 0 ] && pe=$r; done
  if cmp -s $t.sel ../sel2.ref; then sd=same; else sd=DIFF; fi
  T 120 ./$t word 15982665 15982662 7783194 1766829 > $t.word 2>> $t.err; we=$?
  T 300 ./$t selftest > $t.self 2>&1; se=$?
  echo "$t prod_run_exit=$pe prod_run=$sd prod_word_exit=$we selftest_exit=$se msg=$(grep -m1 -o 'SELFCHECK word [a-z ]*' $t.err | tr ' ' _)" >> mtest3_$TAG.out
done
echo "all done" >> mtest3_$TAG.out
