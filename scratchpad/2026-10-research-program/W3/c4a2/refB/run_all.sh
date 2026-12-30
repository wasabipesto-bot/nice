#!/bin/sh
# Referee B batch: one process at a time, nice 19, outputs to text files, marker file at the end.
cd "$(dirname "$0")"
rm -f DONE
{
nice -n 19 python3 -I rb_tree.py 7 10 6 300 1
nice -n 19 python3 -I rb_tree.py 7 20 6 200 2
nice -n 19 python3 -I rb_tree.py 7 30 4 100 3
nice -n 19 python3 -I rb_tree.py 11 10 5 200 4
nice -n 19 python3 -I rb_tree.py 11 20 3 100 5
nice -n 19 python3 -I rb_tree.py 13 10 4 100 6
} > tree.out 2>&1
{
nice -n 19 python3 -I rb_inst.py 7 10 0 0 3 20 11 1
nice -n 19 python3 -I rb_inst.py 7 10 2 3 3 20 12 1
nice -n 19 python3 -I rb_inst.py 7 10 4 4 3 20 13 1
nice -n 19 python3 -I rb_inst.py 7 20 2 3 2 10 14 1
nice -n 19 python3 -I rb_inst.py 11 10 0 0 2 10 15 0
nice -n 19 python3 -I rb_inst.py 11 10 3 4 2 10 16 0
} > inst.out 2>&1
{
for bb in 196 400 900 1600; do nice -n 19 python3 -I rb_atoms.py atoms $bb 10 7; done
nice -n 19 python3 -I rb_atoms.py e3 7 10 6 8
} > atoms.out 2>&1
date -u > DONE
