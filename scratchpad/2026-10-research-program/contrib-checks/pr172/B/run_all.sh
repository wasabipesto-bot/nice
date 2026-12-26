#!/bin/bash
# sequential, one process at a time; marker at end
cd "$(dirname "$0")"
P=/opt/homebrew/bin/python3
nice -n 19 timeout 900 $P -I -B s1_cover.py 22 400 > out_s1.txt 2>&1
nice -n 19 timeout 600 $P -I -B s2_quad.py 7 4000 > out_s2.txt 2>&1
nice -n 19 timeout 900 $P -I -B s3_win.py 30 2 pairs 100000 > out_s3_30_2.txt 2>&1
nice -n 19 timeout 600 $P -I -B s3_win.py 210 1 pairs 100000 > out_s3_210_1.txt 2>&1
nice -n 19 timeout 900 $P -I -B s3_win.py 210 2 pairs 6 > out_s3_210_2.txt 2>&1
date -u > DONE.marker
