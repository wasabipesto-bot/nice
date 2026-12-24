#!/bin/sh
# referee tl2q-pe-ref run1 on the M4: Lemma C checks, sequential (one process at a time)
cd ~/claude/w3-tl2q-pe-ref || exit 1
python3 -I lc.py adv > lc_adv.txt 2>&1
python3 -I lc.py all14 > lc_all14.txt 2>&1
touch run1.done
