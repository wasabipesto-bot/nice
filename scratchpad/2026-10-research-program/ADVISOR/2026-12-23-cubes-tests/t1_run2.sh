#!/bin/sh
for args in "7 5 6,7,8 8 3 1 all -1 ctrl" "11 4 5,6 8 3 1 all -1 ctrl" "5 6 8,9 8 3 1 all -1 ctrl" "7 5 6,7,8 8 3 2 all -1" "11 4 5,6 8 3 2 all -1"; do
  nice -n 19 timeout 600 python3 -I t1_adversary.py $args
done
echo done
