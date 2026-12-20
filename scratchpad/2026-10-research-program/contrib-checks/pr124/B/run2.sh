#!/bin/sh
./tent2 1 1 0 21 3000 > out2_r1_T1-3000.txt
./tent2 2 40 0 22 4 1000000000000 > out2_r2-40_allA_bigz.txt
for r in 512 997 1000 1024 1331 2000; do ./tent2 $r $r 1 $r; done > out2_selected_large_r.txt
echo done > DONE2
