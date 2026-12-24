#!/bin/sh
# referee tl2q-bp-ref run1: Lemma C'' checks
cd ~/claude/w3-tl2q-bp-ref || exit 1
python3 -I lc2.py > lc2_out.txt 2>&1
touch run1.done
