#!/bin/bash
cd ~/research/adv-c12smooth
timeout 300 python3 -I t8_sqcube.py 531442 u3full_531442.txt 59050 > t8_59050.out
timeout 3000 python3 -I t8_sqcube.py 147457 u3full_147457.txt > t8_147457.out
timeout 3000 python3 -I t8_sqcube.py 531442 u3full_531442.txt > t8_531442.out
echo CHAIN5_DONE >> chain5.log
