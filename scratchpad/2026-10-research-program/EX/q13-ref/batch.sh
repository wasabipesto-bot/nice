#!/bin/sh
# Referee of Q13: SOS identities, sandwich, two exact examples. Sequential, nice 19.
cd ~/claude/ex-q13-ref || exit 1
date -u > batch.start
: > corn.out
for a in "sos 3 5 1 1" "sos 3 6 1 2" "sos 5 5 1 3" "ex max" "ex min"; do
  nice -n 19 timeout 500 python3 -I corn.py $a >> corn.out 2>&1
done
date -u > batch.done
