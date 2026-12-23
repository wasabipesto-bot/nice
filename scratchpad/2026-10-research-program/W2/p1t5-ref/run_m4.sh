#!/bin/bash
cd ~/claude/p1t5-ref
nice -n 19 cc -O2 -o tree5 tree5.c || exit 1
nice -n 19 ./tree5 D 6 26 34 > out_D.txt 2>&1
nice -n 19 ./tree5 F 6 26 34 38 46 58 62 74 > out_F.txt 2>&1
date -u > run.done
