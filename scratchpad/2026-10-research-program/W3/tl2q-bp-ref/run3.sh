#!/bin/sh
# referee tl2q-bp-ref run3: Lemma P1 and Proposition P2 by enumeration (sequential)
cd ~/claude/w3-tl2q-bp-ref || exit 1
for a in "5 6" "7 5" "11 4" "13 4" "17 3"; do python3 -I p1ref.py $a; done > p1ref_out.txt 2>&1
for a in "5 3" "7 4" "13 4" "11 5" "17 4"; do python3 -I p1ref.py $a p2; done >> p1ref_out.txt 2>&1
touch run3.done
