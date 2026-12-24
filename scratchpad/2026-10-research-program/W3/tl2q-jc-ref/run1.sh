#!/bin/sh
# referee tl2q-jc-ref run1: Propositions S and G on full trees (sequential)
cd ~/claude/w3-tl2q-jc-ref || exit 1
for a in "10 6" "14 5" "22 4" "26 4" "34 4"; do python3 -I sg.py $a; done > sg_out.txt 2>&1
touch run1.done
