#!/bin/sh
# Lemma I at H >= 156, Theorem D adversary, (CT_K) adversary. Sequential, nice 19. Referee of Q10.
cd ~/claude/exq-q10ref || exit 1
date -u > b2.start
: > li.out
nice -n 19 timeout 900 ./li 13 4 1 1 1 2 >> li.out 2>&1
nice -n 19 timeout 900 ./li 13 4 1 2 -3 2 >> li.out 2>&1
nice -n 19 timeout 900 ./li 3 9 1 1 1 5 >> li.out 2>&1
: > td_chain.out
for cfg in "3 1 5 0 1" "3 1 5 1 1" "3 1 5 2 1" "3 1 5 3 1" "5 1 4 0 1" "5 1 4 1 1" "5 1 4 2 1" "2 2 7 0 2" "2 2 7 1 2" "2 2 7 3 2"; do
  set -- $cfg
  nice -n 19 timeout 900 python3 -I td.py chain $1 $2 $3 $4 $5 1 1 40 20 11 3 2 >> td_chain.out 2>&1
done
: > adv.out
for cfg in "3 5 3 2" "3 6 3 2" "3 7 3 2" "3 8 2 1" "5 4 3 2" "5 5 2 1" "7 4 2 1"; do
  set -- $cfg
  nice -n 19 timeout 2400 ./ct $1 $2 1 7 5 $3 $4 >> adv.out 2>&1
done
date -u > b2.done
