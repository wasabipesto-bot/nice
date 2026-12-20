#!/bin/sh
# Fault injection on the M4: for each mutant, build and run every detector; one line per mutant.
# Run from ~/claude/c12-review with: nice -n 19 sh mtest.sh m01 m02 ...   (references must exist: run_101_3000.ref, run_sel5.ref)
T() { perl -e 'alarm shift; exec @ARGV' "$@"; }
for t in "$@"; do
  cc -O2 -w -o mut/$t mut/$t.c 2>mut/$t.build || { echo "$t BUILD-FAIL"; continue; }
  T 300 ./mut/$t selftest > mut/$t.self 2>&1; se=$?
  sp=$(grep -c "PASSED" mut/$t.self)
  T 300 ./mut/$t run 101 3000 > mut/$t.run 2> mut/$t.runerr; re=$?
  if cmp -s mut/$t.run run_101_3000.ref; then rd=same; else rd=DIFF; fi
  T 300 ./mut/$t stest 101 3000 1 10 > mut/$t.stest 2>&1; ste=$?
  sterr=$(grep '^stest' mut/$t.stest | sed 's/.*errors \([0-9]*\).*/\1/')
  T 600 python3 -I brute.py ends mut/$t.run 101:3000 > mut/$t.brute 2>&1
  bm=$(grep '^TOTAL' mut/$t.brute | sed 's/.*mismatching_bases=//')
  C12X_CHKSTEP=1 T 60 ./mut/$t fast 10 10 > mut/$t.b10 2>&1; b10=$(grep -c 'W 10 6 9 1 1 NICE' mut/$t.b10)
  : > mut/$t.sel; se5=0
  for b in 59050 100125 100665 101625 104265; do T 300 ./mut/$t run $b $b >> mut/$t.sel 2>&1 || se5=$?; done
  if cmp -s mut/$t.sel run_sel5.ref; then sd=same; else sd=DIFF; fi
  echo "$t selftest_exit=$se passed=$sp run_exit=$re run101-3000=$rd stest_exit=$ste stest_errors=${sterr:-?} brute_mismatch_bases=${bm:-?} found69=$b10 sel5_exit=$se5 sel5=$sd"
done
