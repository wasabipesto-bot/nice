# Referee B, PR 176: second detached run (start only after DONE_big exists): lemma tests, then every class of I_b
cd ~/claude/contrib-check-pr176-b
/opt/homebrew/bin/python3 -I lemmas.py > lemmas.out 2>&1
/usr/bin/cc -O2 -o qavg2 qavg.c
for b in 12 13 14 17 18 20 22 24 25; do ./qavg2 $b 600 all > allcls_$b.txt; done
date -u > DONE_next
