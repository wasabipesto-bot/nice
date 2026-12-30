#!/bin/bash
# Referee B, PR 280: one sequential run, one python process at a time, nice 19.
cd "$(dirname "$0")"
P=/opt/homebrew/bin/python3
echo $$ > run.pid
nice -n 19 $P -I -B shell.py literal 40 > literal.txt 2> err.txt
nice -n 19 $P -I -B shell.py grid 1 300 > grid.txt 2>> err.txt
nice -n 19 $P -I -B shell.py edge 8000 7999 8001 > edge8000.txt 2>> err.txt
nice -n 19 $P -I -B rows.py 20 1 1/20 21/400 > rows20.txt 2>> err.txt
nice -n 19 $P -I -B rows.py 100 1 1/100 1/2 > rows100.txt 2>> err.txt
nice -n 19 $P -I -B rows.py 250 1 1/250 1/2 > rows250.txt 2>> err.txt
touch DONE
