#!/bin/bash
# Part A full run (W2/P6-TEMPLATES.md section 7b): two base ranges, one after the other (one process at a time).
cd ~/claude/w2-p6b
date -u > runA.started
nice -n 19 python3 -I parta.py run 810 1321 20261226 200 cert_810_3201_a.txt
nice -n 19 python3 -I parta.py run 1322 3201 20261227 200 cert_810_3201_b.txt
date -u > runA.finished
