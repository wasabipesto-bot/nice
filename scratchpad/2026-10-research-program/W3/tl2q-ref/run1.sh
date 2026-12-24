#!/bin/sh
# referee tl2q-ref run1 on the M4: sequential, one process at a time
cd ~/claude/w3-tl2q-ref || exit 1
cc -O2 -o rc rc.c || exit 1
./rc 22 11 4 > rc_22_11.txt
./rc 26 6 4 > rc_26_6.txt
./rc 34 5 3 > rc_34_5.txt
touch run1.done
