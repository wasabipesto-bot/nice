#!/bin/bash
# usage: run.sh NAME SEED NPER WHICH
cd ~/claude/contrib-check-pr100-b
/opt/homebrew/bin/python3 -I gen.py $2 $3 $4 > g_$1.txt
cut -d" " -f1,2 g_$1.txt | ./ends > e_$1.txt
echo done > done_$1
