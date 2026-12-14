#!/bin/sh
cd ~/research/xii9check
nice -n 10 timeout 7000 ./ck base - 20000 300 29 1 < listA1.txt > outA1.txt 2> errA1.txt
nice -n 10 timeout 3000 ./ck base - 0 -1 17 3 < listC5.txt > outC5.txt 2> errC5.txt
echo done1 > done1.flag
