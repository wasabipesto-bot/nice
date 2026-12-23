#!/bin/sh
for args in "cube 4 10 1" "rand 4 10 2" "perm 4 10 3" "cube 3 10 4 5 8" "perm 3 10 5 5 8"; do
  nice -n 19 timeout 900 python3 -I t3_blocks.py $args
done
echo done
