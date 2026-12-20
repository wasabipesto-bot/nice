#!/bin/sh
# run2: 48 random bases (seed 20261220, uniform on 1,000,002..16,000,000, b mod 5 != 1), then the 9 test bases;
# per base, interleaved: bridge (unmodified), c12x comparison mode, c12x lean mode.  CPU seconds from /usr/bin/time.
cd ~/claude/c12-run2
BASES="$(cat sample48_bases.txt) 1000109 2359297 4782970 8035969 9437185 12209442 14348908 14821685 15947938"
date -u > sample.log
for b in $BASES; do
  /usr/bin/time -p ./bridge run $b $((b+1)) > sb_$b.out 2> sb_$b.time
  /usr/bin/time -p ./c12x fast $b $b 1 16 1 > sx_$b.out 2> sx_$b.time
  /usr/bin/time -p ./c12x fast $b $b 1 16 0 > sl_$b.out 2> sl_$b.time
  echo "$b $(awk '/user/{print $2}' sb_$b.time) $(awk '/user/{print $2}' sx_$b.time) $(awk '/user/{print $2}' sl_$b.time)" >> sample.log
done
date -u >> sample.log
echo "all done" >> sample.log
