#!/bin/sh
cd ~/claude/line-a
date -u > run29.started
nice -n 19 venv/bin/python lt.py S 29 9 6 3 1 1 0 215 720 271 720 S29g > log_S29g.txt 2>&1
nice -n 19 venv/bin/python lt.py C6A 29 C29 > log_C29.txt 2>&1
nice -n 19 venv/bin/python lt.py S 29 9 6 3 1 1 0 211 720 268 720 S29x > log_S29x.txt 2>&1
date -u > run29.done
