#!/bin/sh
# usage (in ~/claude/c12-review/v3): nice -n 19 sh mtest_v3.sh TAG...
T() { perl -e 'alarm shift; exec @ARGV' "$@"; }
for t in "$@"; do
  d=vm/$t
  cc -O2 -w -o $d/c12x $d/c12x_v3.c 2>$d/build || { echo "$t BUILD-FAIL"; continue; }
  T 600 $d/c12x selftest > $d/self 2>&1; se=$?
  T 300 $d/c12x run 101 3000 > $d/run 2>$d/runerr; re=$?
  cmp -s $d/run r3a.out && rd=same || rd=DIFF
  T 300 $d/c12x run 8000265 8000265 > $d/w8 2>$d/w8err; we=$?
  # production path, L > 20,000 (no schoolbook cross-check): exit codes of mode word (word_check incl. mod_check)
  ex=""
  for w in "104265 21622 104262 10649" "1006425 258374 1006422 125465" "200003 200002 0 1" "200003 1 200002 39999" "15982665 15982662 7783194 1766829"; do
    set -- $w; T 300 $d/c12x word $1 $2 $3 $4 > $d/wo 2>$d/we; ex="$ex$?,"
  done
  echo "$t selftest_exit=$se run_exit=$re run101-3000=$rd run8000265_exit=$we word_exits(L>20000)=$ex ($(cat $d/DESC))"
done
