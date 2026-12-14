#!/bin/bash
cd ~/research/adv-c12smooth
for b in 36865 1153; do
  echo $b > tl4_$b.txt
  timeout 300 ./cov2 tl4_$b.txt 1 10 100000000 | grep ^U | cut -d" " -f3 | sort > u2_$b.txt
  timeout 300 ./cov3 tl4_$b.txt 1 10 100000000 | grep ^U | cut -d" " -f3 | sort > u3_$b.txt
  comm -23 u2_$b.txt u3_$b.txt | shuf -n 300 --random-source=<(yes) > new1B_$b.txt
  timeout 1200 python3 -I t7_1Bcheck.py $b 1 10 new1B_$b.txt > t7_$b.out
done
timeout 3000 ./cov3 L6.txt 1 10 12 > c3_scale.out
echo CHAIN4_DONE >> chain4.log
