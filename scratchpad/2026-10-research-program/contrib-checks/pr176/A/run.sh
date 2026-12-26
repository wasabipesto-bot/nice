#!/bin/bash
# Referee A, pull request 176: exact averages at small admissible bases. One process at a time.
cd "$(dirname "$0")"
echo $$ > run.pid
/usr/bin/cc -O2 -o avg avg.c -lm || exit 1
for b in 5 8 9 10 12 13 14 17 18 20 22 24 25 28 30; do ./avg $b > out-$b.txt; done
./avg 29 10 7 > out-29-K10.txt
/opt/homebrew/bin/python3 -I -B lemmas.py > lemmas.txt 2>&1
date -u > DONE
