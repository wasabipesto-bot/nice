#!/bin/bash
# run6.sh (W2/P1T level 5): after run5. One process at a time, nice 19.
cd ~/claude/w2-p1t/level5
timeout 900 nice -n 19 python3 -I famcheck5.py 26:5 34:5 > famcheck5_m4.txt
timeout 900 nice -n 19 python3 -I evenq0.py 6 > evenq0_6.txt
timeout 900 nice -n 19 python3 -I oddtable.py 13 15 17 > oddtable_13_17.txt
echo finished > run6.done
