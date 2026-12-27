#!/bin/bash
# batch 1: identities, exact trees, mutants (sequential, one process at a time)
cd ~/claude/contrib-check-pr204-b
P=/opt/homebrew/bin/python3
for args in "verify 5 15626 30" "verify 101 10202 25" "verify 7 117650 12" \
  "exact 5 6 3 2" "exact 7 8 5 2" "exact 13 4 5 2" "exact 11 6 6 2" "exact 7 10 7 2" "exact 5 18 9 2" \
  "exact 5 15626 8 2" "exact 7 117650 7 2" "exact 11 1771562 5 2" \
  "exact 7 10 7 1" "exact 7 10 7 3" "exact 11 6 6 8" "exact 13 4 5 10" \
  "next 5 3 4" "next 7 4 3" "next 5 6 3" "next 5 6 1" "next 7 10 1" \
  "unif 5 6 9 1 2" "unif 5 6 9 1 2 mut" "unif 5 2 10 2 2" "unif 5 2 10 2 2 mut" "unif 7 2 8 2 2"; do
  echo "== $args"; nice -n 19 $P -I -B b204.py $args
done
echo MARK-RUN1-END
