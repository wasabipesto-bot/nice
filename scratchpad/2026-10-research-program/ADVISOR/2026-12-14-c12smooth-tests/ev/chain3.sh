#!/bin/bash
cd ~/research/adv-c12smooth
for b in 36865 100025; do
  timeout 900 python3 -I t6_ref.py $b 1 10 > t6_ref_$b.out
  echo $b > tl3_$b.txt; timeout 300 ./cov2 tl3_$b.txt 1 10 100000000 > t6_c_$b.out
done
timeout 3000 ./cov2 L6.txt 1 10 12 > c2_scale.out
echo CHAIN3_DONE >> chain3.log
