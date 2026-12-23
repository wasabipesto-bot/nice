#!/bin/sh
# Structured families for (CT_K) at small b. Sequential, nice 19. Referee of Q10.
cd ~/claude/exq-q10ref || exit 1
date -u > b1.start
: > b1.out
for cfg in "3 5" "3 6" "3 7" "3 8" "3 9" "5 4" "5 5" "5 6" "7 4" "7 5"; do
  set -- $cfg
  for fam in 0 1 2 3 4 5 6; do
    for seed in 1 2 3; do
      nice -n 19 timeout 600 ./ct $1 $2 1 $fam $seed >> b1.out 2>&1
      [ $fam -eq 0 ] && break
    done
  done
done
date -u > b1.done
