#!/bin/sh
cd ~/research/xii9check
nice -n 10 timeout 7000 ./ck base - 20000 300 29 2 < listA2.txt > outA2.txt 2> errA2.txt
nice -n 10 timeout 7000 ./ck base - 20000 300 29 4 < listBig.txt > outBig.txt 2> errBig.txt
echo done2 > done2.flag
