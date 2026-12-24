#!/bin/sh
# referee tl2q-bp-ref run2: Lemma C'' checks at n = 3 (G_n via completions)
cd ~/claude/w3-tl2q-bp-ref || exit 1
python3 -I lc2.py 34,3,8,12 38,3,9,6 > lc2_out_n3.txt 2>&1
touch run2.done
