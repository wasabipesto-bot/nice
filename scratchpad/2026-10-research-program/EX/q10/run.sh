#!/bin/sh
# Sequential batch for Q-CUBES-TWOSIDED.md (M4, ~/claude/exq-q10). One process at a time, nice 19.
cd ~/claude/exq-q10 || exit 1
date -u > run.start
nice -n 19 timeout 600 python3 -I t1_identities.py > t1.out 2>&1
: > t2.out
for args in "3 7 1 1 1 2 3" "3 8 1 1 1 2 3" "3 9 1 1 1 2 3" "3 10 1 1 1 2 3" "3 11 1 1 1 2 3" "3 12 1 1 1 2 3" \
            "3 10 1 2 1 3 2" "3 12 1 1 2 3 2" \
            "5 5 1 1 1 1 3" "5 6 1 1 1 1 3" "5 7 1 1 1 1 3" "5 8 1 1 1 1 3" "5 7 1 1 1 2 3" "5 8 1 3 2 2 3" \
            "7 5 1 1 1 1 3" "7 6 1 1 1 1 3" "7 7 1 1 1 1 3" "7 7 1 2 3 2 2"; do
  nice -n 19 timeout 900 ./t2_collision $args >> t2.out 2>&1
done
: > t3.out
# adversarial search: every block position, flat quadratic block (mode 1); one control with the block = 1 (mode 0)
for cfg in "3 8 1 1 1 X 1" "3 9 1 1 1 X 2" "5 6 1 1 1 X 1" "7 5 1 1 1 X 1"; do
  set -- $cfg; b=$1; L=$2; D=$3; r=$4; S=$5; h=$7
  W=$((L+5*D+3)); p=0
  while [ $((p+h)) -le $W ]; do
    nice -n 19 timeout 900 ./t3_adv $b $L $D $r $S $p $h 8 6 11 0 1 >> t3.out 2>&1
    p=$((p+1))
  done
done
nice -n 19 timeout 900 ./t3_adv 5 6 1 1 1 4 1 8 6 11 0 0 >> t3.out 2>&1
date -u > run.done
