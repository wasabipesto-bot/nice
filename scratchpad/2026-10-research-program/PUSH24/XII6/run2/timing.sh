#!/bin/sh
# run2 timing: bridge (unmodified) and c12x at the same bases, one after the other, single thread.
cd ~/claude/c12-run2
BASES="1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938"
date -u > timing.log
for b in $BASES; do
  /usr/bin/time -p ./bridge run $b $((b+1)) > br_$b.out 2> br_$b.time
  /usr/bin/time -p ./c12x fast $b $b > x_$b.out 2> x_$b.time
  echo "$b bridge $(grep user br_$b.time) c12x $(grep user x_$b.time)" >> timing.log
done
date -u >> timing.log
echo "all done" >> timing.log
