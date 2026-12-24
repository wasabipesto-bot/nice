#!/bin/sh
# referee tl2q-pe-ref run3 on the M4: Lemma C checks, sequential
cd ~/claude/w3-tl2q-pe-ref || exit 1

python3 -I lc.py adv > lc_adv2.txt 2>&1
touch run3.done
