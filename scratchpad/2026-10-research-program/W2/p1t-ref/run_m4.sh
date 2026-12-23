#!/bin/bash
# Referee's M4 run: one process at a time, sequential, nice 19. Directory ~/claude/w2-p1tref/
cd ~/claude/w2-p1tref || exit 1
./rcount 3 200 4 > r_3_200_K4.txt
./rcount 201 600 3 > r_201_600_K3.txt
for b in 10 14 22; do ./rcount $b $b 7 c; done > cls_2q.txt
./rcount 26 26 6 c >> cls_2q.txt
./rcount 34 34 6 c >> cls_2q.txt
for b in 38 46 58 62; do ./rcount $b $b 5 c; done >> cls_2q.txt
for b in 74 82 86 94 106 118 122; do ./rcount $b $b 4 c; done >> cls_2q.txt
./rcount 50 50 5 c > cls_2p2.txt
./rcount 98 98 4 c >> cls_2p2.txt
touch run.done
