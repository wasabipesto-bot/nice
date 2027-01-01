#!/bin/sh
# referee B, PR 316: first batch (sequential, one process at a time)
cd "$(dirname "$0")"
echo $$ > run1.pid
nice -n 19 python3 -I -B shift.py lemmas > lemmas.out 2> err1.txt
nice -n 19 python3 -I -B shift.py suite 316 > suite.out 2>> err1.txt
nice -n 19 python3 -I -B shift.py search 1 3000 mixed > search_mixed.out 2>> err1.txt
nice -n 19 python3 -I -B shift.py search 2 1500 taylor > search_taylor.out 2>> err1.txt
nice -n 19 python3 -I -B shift.py search 3 1500 finer > search_finer.out 2>> err1.txt
date -u > run1.done
