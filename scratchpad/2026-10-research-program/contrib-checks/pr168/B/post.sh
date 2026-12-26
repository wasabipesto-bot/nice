#!/bin/sh
# Lemma runs after the sweep (one process at a time), nice 19.  Output post.out, marker post.done.
cd "$(dirname "$0")"
for b in 45 64 96 128 150 180 198 204 209; do nice -n 19 ./lemmas $b 1 0.1 1.0; done
for b in 7 10 12 16 22 23 26 30; do nice -n 19 ./lemmas $b 2 0.1 1.0; done
for b in 4 5 6 8; do nice -n 19 ./lemmas $b 3 0.1 1.0; done
for a in "3 4" "4 4" "2 6" "2 8" "2 10"; do nice -n 19 ./lemmas $a 0.1 1.0; done
nice -n 19 /opt/homebrew/bin/python3 -I selector.py
nice -n 19 /opt/homebrew/bin/python3 -I slopes.py
date -u > post.done
