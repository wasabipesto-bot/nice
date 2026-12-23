#!/bin/sh
# one process at a time, nice 19, each under timeout
for args in "5 6 8 8 3 1 all" "5 6 8,9 8 3 1 all" "5 6 8,9 8 3 1 cube" "7 5 6 8 3 1 all" "7 5 6,7 8 3 1 all" "7 5 6,7,8 8 3 1 all" "11 4 5 8 3 1 all" "11 4 5,6 8 3 1 all"; do
  nice -n 19 timeout 600 python3 -I t1_adversary.py $args
done
echo done
