#!/bin/bash
# run2p2.sh (W2/P1T level 3, referee check of R4): T_1..T_4 for b = 50, 98, 242, 338 with the first assignment's tk.c.
cd ~/claude/w2-p1t/level3
cp ../tk.c . && cc -O2 -o tk tk.c || exit 1
for b in 50 98 242 338; do timeout 900 nice -n 19 ./tk $b $b 4; done > tk_2p2_K4.txt
echo finished > run2p2.done
