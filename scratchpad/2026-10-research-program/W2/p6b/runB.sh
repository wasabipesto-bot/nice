#!/bin/bash
cd ~/claude/w2-p6b
date -u > runB.started
nice -n 19 python3 -I partb.py 101 600 cert_101_809_a.txt
nice -n 19 python3 -I partb.py 601 809 cert_101_809_b.txt
date -u > runB.finished
