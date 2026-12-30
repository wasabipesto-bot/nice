#!/bin/sh
# Referee B, pull request 262: the cases, one after another (one computing process at a time).
cd "$(dirname "$0")"
PY=/opt/homebrew/bin/python3
for args in \
  "table 11 2 2 8 2 4" \
  "table 11 2 2 8 2 4 extra" \
  "table 5 2 1 4 2 3" \
  "table 7 3 1 6 3 4" \
  "table 13 1 2 8 5 3" \
  "table 9 2 1 5 2 3" \
  "T 11 1 1 6 2 3" \
  "T 7 2 1 6 3 3" \
  "T 5 3 1 5 2 3 extra" \
  "T 7 2 2 6 2 2" \
  "T 11 2 1 6 2 2 extra" ; do
  echo "=== $args" >> out.txt
  nice -n 19 $PY -I b262.py $args >> out.txt 2>> err.txt
  echo "exit $?" >> out.txt
done
for args in "31 1 6 3 1/2,1,3/2" "53 1 6 2 1/2,1,5/2" "41 2 6 2 1/4,1/2" ; do
  echo "=== rone $args" >> out.txt
  nice -n 19 $PY -I rone.py $args >> out.txt 2>> err.txt
  echo "exit $?" >> out.txt
done
date -u > DONE
