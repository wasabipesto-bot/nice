#!/bin/bash
# v2 fault injection on the M4: per mutant, build and run the detectors; one line per mutant into mtest2_TAG.out.
# Detectors: selftest (exit, PASSED); run 101..3000 (exit, output vs v2's reference run2_101_3000.ref);
# wtest 101..1000 (both products on every surviving word; exit, mismatches); 69 in base 10 (fast 10 10);
# run at 1006425, 8000265 (bases with a word: exit, output vs reference sel2.ref).
cd ~/claude/c12-run2/mut2
T() { perl -e 'alarm shift; exec @ARGV' "$@"; }
TAG=$1; shift
for t in "$@"; do
  cc -O2 -w -o $t $t.c 2>$t.build || { echo "$t BUILD-FAIL" >> mtest2_$TAG.out; continue; }
  T 300 ./$t selftest > $t.self 2>&1; se=$?; sp=$(grep -c "PASSED" $t.self)
  T 300 ./$t run 101 3000 > $t.run 2> $t.runerr; re=$?
  if cmp -s $t.run ../run2_101_3000.ref; then rd=same; else rd=DIFF; fi
  T 600 ./$t wtest 101 1000 > $t.wt 2> $t.wterr; we=$?; wm=$(tail -1 $t.wt | sed -n 's/.*mismatches \([0-9]*\).*/\1/p')
  T 60 ./$t fast 10 10 > $t.b10 2>&1; b10=$(grep -c 'W 10 6 9 1 1 NICE' $t.b10)
  : > $t.sel; s2=0; for b in 1006425 8000265; do T 300 ./$t run $b $b >> $t.sel 2>&1 || s2=$?; done
  if cmp -s $t.sel ../sel2.ref; then sd=same; else sd=DIFF; fi
  echo "$t selftest_exit=$se passed=$sp run_exit=$re run101-3000=$rd wtest_exit=$we wtest_mismatch=${wm:-?} found69=$b10 words_exit=$s2 words=$sd" >> mtest2_$TAG.out
done
echo "all done" >> mtest2_$TAG.out
