#!/bin/bash
cd ~/research/adv-c12smooth
timeout 2400 ./cov Edigits.txt 1 10 0 pairs > c_pairs.out
timeout 3000 ./cov L5.txt 1 10 30 > c_scale.out
echo CHAIN2_DONE >> chain2.log
