#!/bin/bash
# run7.sh (W2/P1T level 5, referee repairs): data check of R1 and own check of R3. One process at a time, nice 19.
cd ~/claude/w2-p1t/level5
timeout 900 nice -n 19 python3 -I r1check.py 26 38 62 > r1check_m4.txt
timeout 1500 nice -n 19 python3 -I lpmine.py 5:143 7:285 > lpmine_m4.txt
echo finished > run7.done
