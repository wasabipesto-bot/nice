#!/bin/bash
# V on every coprime split with P >= 3 of b = 30..120 (10 | b) that fits the 128-bit arithmetic and <= 1.1e9 suffixes.
# The first lines also recompute the words directly (bignum) for the first 2000 eta; MUT=1 must make that check fail.
ulimit -v 1000000 2>/dev/null
set -u
for t in "30 3 10" "40 5 8" "60 3 20" "60 4 15"; do timeout 60 ./v $t check; done
echo "--- mutant (window divided by P^(2s-1)): the direct check must fail"
MUT=1 timeout 60 ./v 60 3 20 check
MUT=1 timeout 60 ./v 40 5 8 check
echo "---"
for t in "30 3 10" "40 5 8" "40 8 5" "60 3 20" "60 4 15" "60 5 12" "60 12 5" "60 15 4" "60 20 3" \
         "70 5 14" "70 7 10" "70 10 7" "70 14 5" "80 5 16" "90 5 18" "90 9 10" "90 10 9" \
         "100 4 25" "110 5 22" "120 3 40" "120 5 24" "150 3 50"; do
  timeout 300 ./v $t
done
echo done
