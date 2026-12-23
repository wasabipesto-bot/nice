#!/bin/bash
# run_ref.sh (referee of P1T-EVEN): independent certificates for i = 6, 8 (plain, d = 2, special, and d = 3..2i-1),
# then the payment check. One process at a time, nice 19.
cd ~/claude/p1t-even-ref
timeout 1200 nice -n 19 python3 -I evenref.py 6 plain 2 special 3 4 5 6 7 8 9 10 11 > out_i6.txt
timeout 1200 nice -n 19 python3 -I evenref.py pay 6 >> out_i6.txt
timeout 2400 nice -n 19 python3 -I evenref.py 8 plain 2 special 3 4 5 6 7 8 9 10 11 12 13 14 15 > out_i8.txt
timeout 1200 nice -n 19 python3 -I evenref.py pay 8 >> out_i8.txt
echo finished > run.done
