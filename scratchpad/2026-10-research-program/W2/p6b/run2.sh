#!/bin/bash
cd ~/claude/w2-p6b
date -u > run2.started
nice -n 19 python3 -I count_classes.py 101 809 810 3201 3202 7021 > count_classes.txt 2>&1
nice -n 19 python3 -I hybrid.py --phi-only 3202 4000 5000 6000 7020 > hybrid_phi_sample.txt 2>&1
nice -n 19 python3 -I hybrid.py 810 830 900 1200 2000 2500 3000 > hybrid_tau_sample.txt 2>&1
for b in 101 150 200; do
  /usr/bin/time -p timeout 900 nice -n 19 python3 -I gen2.py roots $b $b 0 gen2_$b.txt > gen2_$b.log 2>&1
done
date -u > run2.finished
