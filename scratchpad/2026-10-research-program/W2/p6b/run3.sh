#!/bin/bash
cd ~/claude/w2-p6b
date -u > run3.started
for b in 300 400; do
  /usr/bin/time -p timeout 900 nice -n 19 python3 -I gen2.py roots $b $b 0 gen2_$b.txt > gen2_$b.log 2>&1
done
date -u > run3.finished
