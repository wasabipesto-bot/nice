#!/bin/sh
cd ~/claude/line-a
date -u > runE29.started
nice -n 19 venv/bin/python lt.py S 29 9 6 3 1 -1 0 211 720 268 720 E29x > log_E29x.txt 2>&1
nice -n 19 venv/bin/python lt.py S 29 9 6 3 1 -1 0 224 720 272 720 E29a > log_E29a.txt 2>&1
date -u > runE29.done
