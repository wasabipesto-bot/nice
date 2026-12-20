#!/bin/sh
# usage (in ~/claude/c12-review/v2): nice -n 19 sh mtest_v2.sh TAG...   one line per mutant
T() { perl -e 'alarm shift; exec @ARGV' "$@"; }
for t in "$@"; do
  d=vm/$t
  cc -O2 -w -o $d/c12x $d/c12x_v2.c 2>$d/build || { echo "$t BUILD-FAIL"; continue; }
  cp wdig.c $d/ && cc -O2 -w -o $d/wdig $d/wdig.c 2>>$d/build
  T 600 $d/c12x selftest > $d/self 2>&1; se=$?
  T 300 $d/c12x run 101 3000 > $d/run 2>$d/runerr; re=$?
  cmp -s $d/run r2_101_3000.out && rd=same || rd=DIFF
  T 300 $d/c12x run 8000265 8000265 > $d/w8 2>&1; we=$?
  cmp -s $d/w8 w_8000265.out && wd=same || wd=DIFF
  # production path without the cross-check (L > 20,000): digit strings against Python
  bad=0; n=0
  for w in "104265 21622 104262 10649" "1006425 258374 1006422 125465" "200003 200002 0 1" "200003 1 200002 39999"; do
    set -- $w; n=$((n+1))
    r=$(T 300 $d/wdig $1 $2 $3 $4 $d/d.bin 2>&1) || { bad=$((bad+1)); continue; }
    vd=$(echo "$r" | sed 's/.*verdict=\([A-Za-z]*\).*/\1/')
    T 300 python3 -I checkdig.py $1 $2 $3 $4 $d/d.bin $vd | grep -q PASS || bad=$((bad+1))
  done
  r10=$(T 60 $d/wdig 10 6 9 1 $d/d10.bin); echo "$r10" | grep -q NICE && f69=1 || f69=0
  echo "$t selftest_exit=$se run_exit=$re run101-3000=$rd w8000265_exit=$we w8000265=$wd largeL_digit_fail=$bad/$n found69=$f69 ($(cat $d/DESC))"
done
