#!/bin/sh
# run2.sh -- longer hill-climbing searches (second batch). Output: out_search2.txt
: > out_search2.txt
for cfg in "5 6 1 1 1" "5 6 3 1 1" "7 5 2 1 1" "11 4 1 1 1" "5 5 1 1 1"; do
  for m in 1 3; do ./ol $cfg $m 11 4000 >> out_search2.txt; done
done
echo done >> out_search2.txt
