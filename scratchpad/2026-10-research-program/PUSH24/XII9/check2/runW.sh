#!/bin/sh
cd ~/research/xii9check
while read G M; do nice -n 10 timeout 2400 ./ck wall $G $M 9 $((3*M)); done < wcfg.txt > outW.txt 2> errW.txt
echo doneW > doneW.flag
