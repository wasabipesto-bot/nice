#!/bin/sh
# run2: the 128-bit copy of c12.c (no sieve) at three bases, for its growth with b
cd ~/claude/c12-run2
date -u > timing128.log
for b in 1000109 2000003 4000004; do
  /usr/bin/time -p ./c12_128 search $b $b > s128_$b.out 2> s128_$b.time
  echo "$b c12_128 $(grep user s128_$b.time)" >> timing128.log
done
date -u >> timing128.log
echo "all done" >> timing128.log
