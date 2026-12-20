#!/bin/sh
# run2 timing, second round (c12x after removing 128-bit divisions from the per-digit path):
# bridge (unmodified), c12x in comparison mode (low cut <= h) and c12x in lean mode (low cut from the high side).
cd ~/claude/c12-run2
BASES="1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938"
date -u > timing2.log
for b in $BASES; do
  /usr/bin/time -p ./bridge run $b $((b+1)) > br_$b.out 2> br_$b.time
  /usr/bin/time -p ./c12x fast $b $b 1 16 1 > x_$b.out 2> x_$b.time
  /usr/bin/time -p ./c12x fast $b $b 1 16 0 > xl_$b.out 2> xl_$b.time
  echo "$b bridge $(grep user br_$b.time) c12x-cmp $(grep user x_$b.time) c12x-lean $(grep user xl_$b.time)" >> timing2.log
done
date -u >> timing2.log
echo "all done" >> timing2.log
