#!/bin/sh
# one process at a time: weight, lemmas, hyp; marker at the end
cd "$(dirname "$0")"
for part in weight lemmas hyp; do
  nice -n 19 /opt/homebrew/bin/python3 -E -s -B run_checks.py $part > $part.out 2> $part.err
  echo "$part exit $?" >> status.txt
done
touch DONE
