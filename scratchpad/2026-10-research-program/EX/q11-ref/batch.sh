#!/bin/sh
# Lemma D' check (nat and blk partial translates), sequential, nice 19. Referee of Q11.
cd ~/claude/q11-ref || exit 1
date -u > batch.start
: > dprime.out
for law in nat blk; do
  for cfg in "3 1 5 0 1" "3 1 5 1 1" "3 1 5 2 1" "3 1 5 3 1" "5 1 4 0 1" "5 1 4 1 1" "5 1 4 2 1" "2 2 7 0 2" "2 2 7 1 2" "2 2 7 3 2"; do
    set -- $cfg
    nice -n 19 timeout 600 python3 -I dprime.py $law $1 $2 $3 $4 $5 1 1 40 20 11 2 2 >> dprime.out 2>&1
  done
done
date -u > batch.done
