#!/bin/sh
cd ~/claude/contrib-check-pr122-b
for b in 28 29 30 32 33 34; do ./denum $b > out/ex_$b.txt; done
for b in 35 37 38 39 40; do ./denum $b 1000000000 > out/sm_$b.txt; done
echo done > out/ALLDONE
